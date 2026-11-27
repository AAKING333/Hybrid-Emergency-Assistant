import 'ble_connection_state.dart';
import 'ble_transport.dart';
import 'distress_payload.dart';

/// High-level mesh relay contract consumed by the application layer.
abstract class BleService {
  Stream<DistressPayload> get peerDiscoveredStream;
  Stream<BleConnectionState> get connectionStateStream;

  int get peerCount;
  bool get isAdvertising;

  Future<bool> initialize();
  Future<void> startScanning();
  Future<void> stopScanning();
  Future<void> startAdvertising(DistressPayload payload);
  Future<void> stopAdvertising();
  Future<void> broadcast(DistressPayload payload);

  /// Handles a packet received from a peer: validates, deduplicates, relays
  /// with an incremented hop count and persists it locally.
  ///
  /// Returns null when the packet is corrupt or a duplicate.
  Future<DistressPayload?> processPeerSignal(BlePeerSignal signal);

  Future<void> dispose();
}
