import 'dart:async';
import 'dart:collection';

import 'package:flutter/services.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';

import '../domain/ble/ble_connection_state.dart';
import '../domain/ble/ble_service.dart';
import '../domain/ble/ble_transport.dart';
import '../domain/ble/distress_payload.dart';
import '../domain/ble/payload_compressor.dart';
import 'cbor_compressor_service.dart';
import 'local_storage_service.dart';

/// Dedupes, hops and persists distress packets independently of any BLE
/// platform implementation.
class BLEMeshService implements BleService {
  BLEMeshService({
    required this.transport,
    required this.compressor,
    required this.storage,
    this.maxSeenSignals = 512,
  });

  /// Builds a production mesh relay using the bundled storage directory.
  static Future<BLEMeshService> create({
    required String storageDirectory,
    BleTransport? transport,
    PayloadCompressor? compressor,
  }) async {
    final storage = await LocalStorageService.open(directory: storageDirectory);
    return BLEMeshService(
      transport: transport ?? ReactiveBleTransport(),
      compressor: compressor ?? const CBORCompressorService(),
      storage: storage,
    );
  }

  final BleTransport transport;
  final PayloadCompressor compressor;
  final LocalStorageService storage;
  final int maxSeenSignals;

  final StreamController<DistressPayload> _peerController =
      StreamController<DistressPayload>.broadcast();
  final StreamController<BleConnectionState> _stateController =
      StreamController<BleConnectionState>.broadcast();
  final Queue<String> _seenKeys = Queue<String>();
  final Set<String> _seenSet = <String>{};

  StreamSubscription<BlePeerSignal>? _advertisementSubscription;
  StreamSubscription<BleConnectionState>? _stateSubscription;
  bool _initialized = false;
  bool _advertising = false;

  @override
  Stream<DistressPayload> get peerDiscoveredStream => _peerController.stream;

  @override
  Stream<BleConnectionState> get connectionStateStream =>
      _stateController.stream;

  @override
  int get peerCount => _seenKeys.length;

  @override
  bool get isAdvertising => _advertising;

  @override
  Future<bool> initialize() async {
    final available = await transport.initialize();
    if (!available) {
      _emit(
        BleConnectionStatus.error,
        message: 'BLE is unavailable or permission was denied; mesh relay '
            'remains in offline mode.',
      );
      return false;
    }

    _advertisementSubscription ??= transport.advertisements.listen(
      (signal) => unawaited(processPeerSignal(signal)),
      onError: (Object error) => _emit(
        BleConnectionStatus.error,
        message: 'Peer scan error: $error',
      ),
    );
    _stateSubscription ??= transport.connectionStates.listen(
      _stateController.add,
      onError: (Object error) => _emit(
        BleConnectionStatus.error,
        message: 'BLE state error: $error',
      ),
    );

    _initialized = true;
    _emit(BleConnectionStatus.ready, message: 'BLE mesh relay ready.');
    return true;
  }

  @override
  Future<void> startScanning() async {
    if (!_initialized && !await initialize()) return;
    try {
      await transport.startScanning();
      _emit(BleConnectionStatus.scanning, message: 'Scanning for RescueAgent peers.');
    } catch (error) {
      _emit(BleConnectionStatus.error, message: 'Unable to scan: $error');
    }
  }

  @override
  Future<void> stopScanning() async {
    await transport.stopScanning();
    _emit(BleConnectionStatus.disconnected, message: 'Peer scanning stopped.');
  }

  @override
  Future<void> startAdvertising(DistressPayload payload) async {
    if (!_initialized && !await initialize()) return;
    try {
      final packet = compressor.encode(payload);
      final started = await transport.startAdvertising(packet);
      _advertising = started;
      _emit(
        started ? BleConnectionStatus.advertising : BleConnectionStatus.error,
        message: started
            ? 'Broadcasting local distress signal.'
            : 'This platform cannot advertise a GATT distress characteristic.',
      );
    } catch (error) {
      _advertising = false;
      _emit(BleConnectionStatus.error, message: 'Unable to advertise: $error');
    }
  }

  @override
  Future<void> stopAdvertising() async {
    await transport.stopAdvertising();
    _advertising = false;
    _emit(BleConnectionStatus.disconnected, message: 'Distress broadcast stopped.');
  }

  @override
  Future<void> broadcast(DistressPayload payload) async {
    try {
      await transport.broadcast(compressor.encode(payload));
    } catch (error) {
      _emit(BleConnectionStatus.error, message: 'Relay broadcast failed: $error');
    }
  }

  @override
  Future<DistressPayload?> processPeerSignal(BlePeerSignal signal) async {
    final DistressPayload decoded;
    try {
      decoded = compressor.decode(signal.payload);
    } on FormatException {
      return null;
    }

    final key = '${decoded.patientId}@${decoded.timestamp}';
    if (_seenSet.contains(key)) return null;
    _remember(key);

    final relayed = decoded.copyWith(
      hopCount: decoded.hopCount >= 255 ? 255 : decoded.hopCount + 1,
    );

    await broadcast(relayed);

    try {
      await storage.saveReport(relayed.toTriageReport());
    } catch (error) {
      _emit(
        BleConnectionStatus.error,
        message: 'Peer signal could not be cached: $error',
      );
    }

    _peerController.add(relayed);
    return relayed;
  }

  @override
  Future<void> dispose() async {
    await _advertisementSubscription?.cancel();
    await _stateSubscription?.cancel();
    await transport.dispose();
    await _peerController.close();
    await _stateController.close();
  }

  void _remember(String key) {
    _seenSet.add(key);
    _seenKeys.addLast(key);
    while (_seenKeys.length > maxSeenSignals) {
      _seenSet.remove(_seenKeys.removeFirst());
    }
  }

  void _emit(BleConnectionStatus status, {String? deviceId, String? message}) {
    if (_stateController.isClosed) return;
    _stateController.add(
      BleConnectionState(
        status: status,
        deviceId: deviceId,
        message: message,
      ),
    );
  }
}

/// Attempts to hand an encoded packet to a native GATT peripheral advertiser.
///
/// `flutter_reactive_ble` is a central-only client, so the platform channel is
/// optional. When no native advertiser is installed this fails softly and the
/// mesh keeps scanning/relaying instead of crashing the app.
class MethodChannelBlePeripheral implements BlePeripheral {
  static const MethodChannel channel =
      MethodChannel('com.rescueagent.app/ble_advertiser');

  @override
  Future<bool> startAdvertising(Uint8List packet) async {
    try {
      final started = await channel.invokeMethod<bool>('startAdvertising', {
        'serviceUuid': BLEMeshServiceUuids.service,
        'characteristicUuid': BLEMeshServiceUuids.characteristic,
        'payload': packet,
      });
      return started ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> stopAdvertising() async {
    try {
      await channel.invokeMethod<void>('stopAdvertising');
    } catch (_) {
      // Peripheral mode is optional; never fail the relay because of it.
    }
  }
}

class BLEMeshServiceUuids {
  static const String service = '0000FA10-0000-1000-8000-00805F9B34FB';
  static const String characteristic = '0000FA11-0000-1000-8000-00805F9B34FB';
}

/// Optional peripheral/advertising capability used by [ReactiveBleTransport].
abstract class BlePeripheral {
  Future<bool> startAdvertising(Uint8List packet);
  Future<void> stopAdvertising();
}

/// Central-mode BLE transport backed by `flutter_reactive_ble`.
class ReactiveBleTransport implements BleTransport {
  ReactiveBleTransport({
    FlutterReactiveBle? ble,
    BlePeripheral? peripheral,
    this.statusTimeout = const Duration(seconds: 3),
  })  : _ble = ble ?? FlutterReactiveBle(),
        _peripheral = peripheral ?? MethodChannelBlePeripheral();

  final FlutterReactiveBle _ble;
  final BlePeripheral _peripheral;
  final Duration statusTimeout;

  static final Uuid _serviceUuid = Uuid.parse(BLEMeshServiceUuids.service);
  static final Uuid _characteristicUuid =
      Uuid.parse(BLEMeshServiceUuids.characteristic);

  final StreamController<BlePeerSignal> _advertisements =
      StreamController<BlePeerSignal>.broadcast();
  final StreamController<BleConnectionState> _states =
      StreamController<BleConnectionState>.broadcast();
  final Set<String> _connectedIds = <String>{};

  StreamSubscription<DiscoveredDevice>? _scanSubscription;
  StreamSubscription<BleStatus>? _statusSubscription;
  StreamSubscription<ConnectionStateUpdate>? _connectionSubscription;
  bool _initialized = false;

  @override
  Stream<BlePeerSignal> get advertisements => _advertisements.stream;

  @override
  Stream<BleConnectionState> get connectionStates => _states.stream;

  @override
  Future<bool> initialize() async {
    if (_initialized) return true;
    try {
      final status = await _ble.statusStream
          .firstWhere((value) => value != BleStatus.unknown)
          .timeout(statusTimeout);

      _statusSubscription ??= _ble.statusStream.listen(_onStatus);
      _connectionSubscription ??=
          _ble.connectedDeviceStream.listen(_onConnection);

      final available = status == BleStatus.ready;
      _initialized = available;
      if (!available) {
        _emit(
          BleConnectionStatus.error,
          message: 'BLE unavailable (${status.name}).',
        );
      }
      return available;
    } catch (error) {
      _emit(
        BleConnectionStatus.error,
        message: 'BLE initialization failed: $error',
      );
      return false;
    }
  }

  @override
  Future<void> startScanning() async {
    await _scanSubscription?.cancel();
    try {
      _scanSubscription = _ble
          .scanForDevices(
            withServices: <Uuid>[_serviceUuid],
            scanMode: ScanMode.lowLatency,
            requireLocationServicesEnabled: false,
          )
          .listen(
            _onDeviceDiscovered,
            onError: (Object error) => _emit(
              BleConnectionStatus.error,
              message: 'BLE scan failed: $error',
            ),
          );
    } catch (error) {
      _emit(
        BleConnectionStatus.error,
        message: 'BLE scan could not start: $error',
      );
    }
  }

  @override
  Future<void> stopScanning() async {
    await _scanSubscription?.cancel();
    _scanSubscription = null;
  }

  @override
  Future<bool> startAdvertising(Uint8List packet) async {
    final started = await _peripheral.startAdvertising(packet);
    _emit(
      started ? BleConnectionStatus.advertising : BleConnectionStatus.error,
      message: started
          ? 'Native GATT advertiser started.'
          : 'BLE peripheral mode is not available on this platform.',
    );
    return started;
  }

  @override
  Future<void> stopAdvertising() => _peripheral.stopAdvertising();

  @override
  Future<void> broadcast(Uint8List packet) async {
    for (final deviceId in _connectedIds.toList(growable: false)) {
      try {
        await _ble.writeCharacteristicWithoutResponse(
          QualifiedCharacteristic(
            deviceId: deviceId,
            serviceId: _serviceUuid,
            characteristicId: _characteristicUuid,
          ),
          value: packet,
        );
      } catch (error) {
        _emit(
          BleConnectionStatus.error,
          message: 'Peer write failed for $deviceId: $error',
          deviceId: deviceId,
        );
      }
    }
  }

  @override
  Future<void> dispose() async {
    await _scanSubscription?.cancel();
    await _statusSubscription?.cancel();
    await _connectionSubscription?.cancel();
    await _advertisements.close();
    await _states.close();
    await _peripheral.stopAdvertising();
    try {
      await _ble.deinitialize();
    } catch (_) {
      // Plugin may never have initialized (desktop/emulator/missing permission).
    }
  }

  void _onStatus(BleStatus status) {
    _emit(
      _mapStatus(status),
      message: 'BLE status: ${status.name}',
    );
  }

  void _onConnection(ConnectionStateUpdate update) {
    if (update.connectionState == DeviceConnectionState.connected) {
      _connectedIds.add(update.deviceId);
      _emit(
        BleConnectionStatus.connected,
        deviceId: update.deviceId,
        message: 'Peer connected: ${update.deviceId}',
      );
    } else if (update.connectionState == DeviceConnectionState.disconnected) {
      _connectedIds.remove(update.deviceId);
      _emit(
        BleConnectionStatus.disconnected,
        deviceId: update.deviceId,
        message: 'Peer disconnected: ${update.deviceId}',
      );
    }
  }

  void _onDeviceDiscovered(DiscoveredDevice device) {
    final data = device.serviceData[_characteristicUuid] ??
        device.serviceData[_serviceUuid];
    if (data == null || data.isEmpty) return;
    if (!_advertisements.isClosed) {
      _advertisements.add(
        BlePeerSignal(
          deviceId: device.id,
          payload: Uint8List.fromList(data),
        ),
      );
    }
  }

  void _emit(
    BleConnectionStatus status, {
    String? deviceId,
    String? message,
  }) {
    if (_states.isClosed) return;
    _states.add(
      BleConnectionState(
        status: status,
        deviceId: deviceId,
        message: message,
      ),
    );
  }

  static BleConnectionStatus _mapStatus(BleStatus status) => switch (status) {
        BleStatus.ready => BleConnectionStatus.ready,
        BleStatus.unsupported => BleConnectionStatus.unsupported,
        BleStatus.unauthorized => BleConnectionStatus.unauthorized,
        BleStatus.poweredOff => BleConnectionStatus.poweredOff,
        BleStatus.locationServicesDisabled => BleConnectionStatus.unauthorized,
        BleStatus.unknown => BleConnectionStatus.unknown,
      };
}
