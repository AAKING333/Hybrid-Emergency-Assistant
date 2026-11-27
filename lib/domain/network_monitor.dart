/// Platform-agnostic connectivity abstraction used by the hybrid repository.
abstract class NetworkMonitor {
  Future<bool> isOnline();

  Stream<bool> get onConnectivityChanged;
}
