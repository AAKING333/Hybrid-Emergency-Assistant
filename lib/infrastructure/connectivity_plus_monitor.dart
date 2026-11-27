import 'package:connectivity_plus/connectivity_plus.dart';

import '../domain/network_monitor.dart';

/// Live connectivity monitor backed by `connectivity_plus`.
class ConnectivityPlusMonitor implements NetworkMonitor {
  ConnectivityPlusMonitor({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  static bool _isOnline(List<ConnectivityResult> results) {
    return results.isNotEmpty &&
        results.any((result) => result != ConnectivityResult.none);
  }

  @override
  Future<bool> isOnline() async {
    return _isOnline(await _connectivity.checkConnectivity());
  }

  @override
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.map(_isOnline);
  }
}
