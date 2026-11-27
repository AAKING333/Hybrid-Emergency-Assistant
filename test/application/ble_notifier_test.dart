import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rescue_agent/application/ble_notifier.dart';
import 'package:rescue_agent/application/ble_state.dart';
import 'package:rescue_agent/domain/ble/ble_connection_state.dart';
import 'package:rescue_agent/domain/ble/ble_service.dart';
import 'package:rescue_agent/domain/ble/ble_transport.dart';
import 'package:rescue_agent/domain/ble/distress_payload.dart';

class FakeBleService implements BleService {
  final StreamController<DistressPayload> _peers =
      StreamController<DistressPayload>.broadcast();
  final StreamController<BleConnectionState> _states =
      StreamController<BleConnectionState>.broadcast();

  bool advertising = false;
  int count = 0;

  @override
  Stream<DistressPayload> get peerDiscoveredStream => _peers.stream;

  @override
  Stream<BleConnectionState> get connectionStateStream => _states.stream;

  @override
  int get peerCount => count;

  @override
  bool get isAdvertising => advertising;

  @override
  Future<bool> initialize() async => true;

  @override
  Future<void> startScanning() async {}

  @override
  Future<void> stopScanning() async {}

  @override
  Future<void> startAdvertising(DistressPayload payload) async {
    advertising = true;
  }

  @override
  Future<void> stopAdvertising() async {
    advertising = false;
  }

  @override
  Future<void> broadcast(DistressPayload payload) async {}

  @override
  Future<DistressPayload?> processPeerSignal(BlePeerSignal signal) async => null;

  @override
  Future<void> dispose() async {
    await _peers.close();
    await _states.close();
  }

  void emitPeer(DistressPayload payload) {
    count++;
    _peers.add(payload);
  }
}

void main() {
  const payload = DistressPayload(
    patientId: '550e8400-e29b-41d4-a716-446655440000',
    timestamp: 1764243600123,
    latitude: 51.5,
    longitude: -0.125,
    severity: DistressSeverityCode.redImmediate,
    vitalFlags: DistressVitalFlag.pulsePresent,
  );

  test('streams scanning, advertising, active and disabled states', () async {
    final service = FakeBleService();
    final container = ProviderContainer(
      overrides: [
        bleMeshServiceFactoryProvider.overrideWithValue(() async => service),
      ],
    );
    addTearDown(container.dispose);
    final notifier = container.read(bleMeshNotifierProvider.notifier);

    await notifier.initialize();
    expect(container.read(bleMeshNotifierProvider), isA<BleMeshDisabled>());

    await notifier.startScanning();
    expect(container.read(bleMeshNotifierProvider), isA<BleMeshScanning>());

    await notifier.startAdvertising(payload);
    expect(container.read(bleMeshNotifierProvider), isA<BleMeshAdvertising>());
    expect(container.read(bleBroadcastingProvider), isTrue);

    service.emitPeer(payload);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(bleMeshNotifierProvider), isA<BleMeshActive>());
    expect(container.read(peerSignalCountProvider), 1);
    expect(
      container.read(bleSystemMessagesProvider),
      contains(contains('Received peer signal')),
    );

    await notifier.stop();
    expect(container.read(bleMeshNotifierProvider), isA<BleMeshDisabled>());
    expect(container.read(bleBroadcastingProvider), isFalse);
  });
}
