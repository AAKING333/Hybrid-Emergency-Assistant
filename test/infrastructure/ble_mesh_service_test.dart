import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:rescue_agent/domain/ble/ble_connection_state.dart';
import 'package:rescue_agent/domain/ble/ble_transport.dart';
import 'package:rescue_agent/domain/ble/distress_payload.dart';
import 'package:rescue_agent/infrastructure/ble_mesh_service.dart';
import 'package:rescue_agent/infrastructure/cbor_compressor_service.dart';
import 'package:rescue_agent/infrastructure/local_storage_service.dart';

class FakeBleTransport implements BleTransport {
  FakeBleTransport({this.available = true, this.advertisingSupported = true});

  final bool available;
  final bool advertisingSupported;
  final List<Uint8List> broadcasts = <Uint8List>[];
  final List<Uint8List> advertisedPackets = <Uint8List>[];

  final StreamController<BlePeerSignal> _advertisements =
      StreamController<BlePeerSignal>.broadcast();
  final StreamController<BleConnectionState> _states =
      StreamController<BleConnectionState>.broadcast();

  @override
  Stream<BlePeerSignal> get advertisements => _advertisements.stream;

  @override
  Stream<BleConnectionState> get connectionStates => _states.stream;

  @override
  Future<bool> initialize() async => available;

  @override
  Future<void> startScanning() async {}

  @override
  Future<void> stopScanning() async {}

  @override
  Future<bool> startAdvertising(Uint8List packet) async {
    advertisedPackets.add(packet);
    return advertisingSupported;
  }

  @override
  Future<void> stopAdvertising() async {}

  @override
  Future<void> broadcast(Uint8List packet) async {
    broadcasts.add(packet);
  }

  @override
  Future<void> dispose() async {
    await _advertisements.close();
    await _states.close();
  }

  void emitAdvertisement(BlePeerSignal signal) => _advertisements.add(signal);
}

void main() {
  const compressor = CBORCompressorService();
  const patientId = '550e8400-e29b-41d4-a716-446655440000';

  late Directory directory;
  late LocalStorageService storage;
  late FakeBleTransport transport;
  late BLEMeshService mesh;

  DistressPayload incoming({int hopCount = 1}) {
    return DistressPayload(
      patientId: patientId,
      timestamp: 1764243600123,
      latitude: 51.5,
      longitude: -0.125,
      severity: DistressSeverityCode.yellowDelayed,
      vitalFlags: DistressVitalFlag.pulsePresent |
          DistressVitalFlag.breathingPresent,
      hopCount: hopCount,
    );
  }

  BlePeerSignal signal(DistressPayload payload) {
    return BlePeerSignal(
      deviceId: 'peer-device',
      payload: compressor.encode(payload),
    );
  }

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
    directory = await Directory.systemTemp.createTemp('rescueagent_ble_');
    storage = await LocalStorageService.open(directory: directory.path);
  });

  setUp(() async {
    await storage.clear();
    transport = FakeBleTransport();
    mesh = BLEMeshService(
      transport: transport,
      compressor: compressor,
      storage: storage,
    );
    await mesh.initialize();
  });

  tearDown(() async {
    await mesh.dispose();
  });

  tearDownAll(() async {
    await storage.close();
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  group('BLEMeshService', () {
    test('advertises the encoded local distress payload', () async {
      final local = incoming(hopCount: 0);

      await mesh.startAdvertising(local);

      expect(mesh.isAdvertising, isTrue);
      expect(transport.advertisedPackets, hasLength(1));
      expect(compressor.decode(transport.advertisedPackets.single), local);
    });

    test('increments hop count before re-broadcasting a peer signal', () async {
      final relayed = await mesh.processPeerSignal(signal(incoming(hopCount: 1)));

      expect(relayed, isNotNull);
      expect(relayed!.hopCount, 2);
      expect(transport.broadcasts, hasLength(1));
      expect(compressor.decode(transport.broadcasts.single).hopCount, 2);
      expect(mesh.peerCount, 1);
    });

    test('filters duplicate patient/timestamp packets', () async {
      final packet = signal(incoming());

      final first = await mesh.processPeerSignal(packet);
      final duplicate = await mesh.processPeerSignal(packet);

      expect(first, isNotNull);
      expect(duplicate, isNull);
      expect(transport.broadcasts, hasLength(1));
      expect(mesh.peerCount, 1);
    });

    test('saves valid peer distress signals through LocalStorageService', () async {
      await mesh.processPeerSignal(signal(incoming()));

      final cached = await storage.getReportsForPatient(patientId);
      expect(cached, hasLength(1));
      expect(cached.single.severity.name, 'yellowDelayed');
      expect(cached.single.vitals.heartRateBpm, 80);
      expect(cached.single.latitude, 51.5);
    });

    test('ignores corrupt packets without broadcasting or caching them', () async {
      final relayed = await mesh.processPeerSignal(
        BlePeerSignal(
          deviceId: 'noisy-peer',
          payload: Uint8List.fromList(<int>[0xff, 0x01]),
        ),
      );

      expect(relayed, isNull);
      expect(transport.broadcasts, isEmpty);
      expect(mesh.peerCount, 0);
      expect(await storage.getAllReports(), isEmpty);
    });

    test('relays advertisements received on the transport stream', () async {
      final received = mesh.peerDiscoveredStream.first;
      transport.emitAdvertisement(signal(incoming(hopCount: 4)));
      final payload = await received;

      expect(payload.hopCount, 5);
      expect(mesh.peerCount, 1);
    });

    test('degrades gracefully when BLE is unavailable', () async {
      final unavailableTransport = FakeBleTransport(available: false);
      final unavailableMesh = BLEMeshService(
        transport: unavailableTransport,
        compressor: compressor,
        storage: storage,
      );
      final errorState = unavailableMesh.connectionStateStream.firstWhere(
        (state) => state.status == BleConnectionStatus.error,
      );

      final initialized = await unavailableMesh.initialize();
      final state = await errorState;

      expect(initialized, isFalse);
      expect(state.message, contains('offline mode'));
      await unavailableMesh.dispose();
    });
  });
}
