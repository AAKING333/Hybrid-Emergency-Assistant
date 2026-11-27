import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/ble/ble_connection_state.dart';
import '../domain/ble/ble_service.dart';
import '../domain/ble/distress_payload.dart';
import '../infrastructure/ble_mesh_service.dart';
import 'ble_state.dart';

/// Factory seam: override in tests or on platforms where BLE is unavailable.
typedef BleMeshServiceFactory = Future<BleService> Function();

final bleMeshServiceFactoryProvider = Provider<BleMeshServiceFactory>((ref) {
  return () async {
    final documents = await getApplicationDocumentsDirectory();
    return BLEMeshService.create(
      storageDirectory: '${documents.path}/ble',
    );
  };
});

final bleMeshNotifierProvider =
    NotifierProvider<BleNotifier, BleMeshState>(BleNotifier.new);

final peerSignalCountProvider = Provider<int>((ref) {
  return ref.watch(bleMeshNotifierProvider).peerCount;
});

final bleBroadcastingProvider = Provider<bool>((ref) {
  return ref.watch(bleMeshNotifierProvider).broadcasting;
});

final bleSystemMessagesProvider = Provider<List<String>>((ref) {
  return ref.watch(bleMeshNotifierProvider).messages;
});

/// Latest unique peer signals, newest first, for the tactical radar.
final peerSignalsProvider = Provider<List<DistressPayload>>((ref) {
  ref.watch(bleMeshNotifierProvider);
  return List<DistressPayload>.unmodifiable(
    ref.read(bleMeshNotifierProvider.notifier).peerSignals,
  );
});

enum _Phase { disabled, scanning, advertising, active, error }

/// Exposes live peer count, broadcasting status and system messages while
/// keeping hardware concerns behind [BleService].
class BleNotifier extends Notifier<BleMeshState> {
  BleService? _service;
  StreamSubscription<DistressPayload>? _peerSubscription;
  StreamSubscription<BleConnectionState>? _stateSubscription;
  final List<String> _messages = <String>[];
  final List<DistressPayload> _peerSignals = <DistressPayload>[];
  _Phase _phase = _Phase.disabled;

  List<DistressPayload> get peerSignals => _peerSignals;

  @override
  BleMeshState build() {
    ref.onDispose(() {
      _peerSubscription?.cancel();
      _stateSubscription?.cancel();
      _service?.dispose();
    });
    return const BleMeshState.disabled();
  }

  Future<void> initialize() async {
    try {
      final service = await ref.read(bleMeshServiceFactoryProvider)();
      _service = service;
      _peerSubscription = service.peerDiscoveredStream.listen(_onPeer);
      _stateSubscription = service.connectionStateStream.listen(_onConnection);
      final available = await service.initialize();
      _emit(
        _Phase.disabled,
        message: available
            ? 'BLE mesh initialized.'
            : 'BLE mesh disabled; local triage only.',
      );
    } catch (error) {
      _emit(_Phase.error, message: 'BLE initialization failed: $error');
    }
  }

  Future<void> startScanning() async {
    final service = _service;
    if (service == null) await initialize();
    await _service?.startScanning();
    _emit(_Phase.scanning, message: 'Listening for nearby peers.');
  }

  Future<void> startAdvertising(DistressPayload payload) async {
    final service = _service;
    if (service == null) await initialize();
    await _service?.startAdvertising(payload);
    _emit(
      _Phase.advertising,
      message: service?.isAdvertising ?? false
          ? 'Advertising local distress signal.'
          : 'Advertising is not supported on this device.',
    );
  }

  Future<void> broadcastLocal(DistressPayload payload) {
    return _service?.broadcast(payload) ?? Future<void>.value();
  }

  Future<void> stop() async {
    await _service?.stopScanning();
    await _service?.stopAdvertising();
    _emit(_Phase.disabled, message: 'BLE relay stopped.');
  }

  void _onPeer(DistressPayload payload) {
    _peerSignals.insert(0, payload);
    if (_peerSignals.length > 32) _peerSignals.removeLast();
    _emit(
      _Phase.active,
      message: 'Received peer signal from ${payload.patientId} '
          '(hop ${payload.hopCount}).',
    );
  }

  void _onConnection(BleConnectionState state) {
    if (state.message != null) _emit(_phase, message: state.message);
    if (state.status == BleConnectionStatus.error) {
      _emit(_Phase.error);
    }
  }

  void _emit(_Phase phase, {String? message}) {
    _phase = phase;
    if (message != null && message.isNotEmpty) {
      _messages.add(message);
      if (_messages.length > 20) _messages.removeAt(0);
    }

    final count = _service?.peerCount ?? state.peerCount;
    final messages = List<String>.unmodifiable(_messages);
    final broadcasting = _service?.isAdvertising ?? false;

    state = switch (phase) {
      _Phase.disabled => BleMeshState.disabled(
          peerCount: count,
          broadcasting: broadcasting,
          messages: messages,
        ),
      _Phase.scanning => BleMeshState.scanning(
          peerCount: count,
          broadcasting: broadcasting,
          messages: messages,
        ),
      _Phase.advertising => BleMeshState.advertising(
          peerCount: count,
          broadcasting: broadcasting,
          messages: messages,
        ),
      _Phase.active => BleMeshState.active(
          peerCount: count,
          broadcasting: broadcasting,
          messages: messages,
        ),
      _Phase.error => BleMeshState.error(
          _messages.isEmpty ? 'BLE error' : _messages.last,
          peerCount: count,
          broadcasting: broadcasting,
          messages: messages,
        ),
    };
  }
}
