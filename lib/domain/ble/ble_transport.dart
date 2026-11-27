import 'dart:typed_data';

import 'ble_connection_state.dart';

/// A single encoded distress packet heard from a nearby peer.
class BlePeerSignal {
  const BlePeerSignal({required this.deviceId, required this.payload});

  final String deviceId;
  final Uint8List payload;
}

/// Low-level hardware seam. Platform limitations and permissions are handled
/// by the concrete transport so the mesh service never depends on Flutter BLE
/// directly and can be exercised with fakes on any platform.
abstract class BleTransport {
  Stream<BlePeerSignal> get advertisements;
  Stream<BleConnectionState> get connectionStates;

  /// Returns false when BLE is unavailable, disabled or unauthorized.
  Future<bool> initialize();

  Future<void> startScanning();
  Future<void> stopScanning();

  /// Installs the locally encoded packet as advertised data (peripheral mode)
  /// where the platform supports it.
  Future<bool> startAdvertising(Uint8List packet);
  Future<void> stopAdvertising();

  /// Sends a relayed packet to connected peers.
  Future<void> broadcast(Uint8List packet);

  Future<void> dispose();
}
