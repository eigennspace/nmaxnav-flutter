import 'package:connectivity_plus/connectivity_plus.dart';

/// Network information checker for monitoring connectivity status.
class NetworkInfo {
  final ConnectivityPlus _connectivity;

  NetworkInfo() : _connectivity = ConnectivityPlus();

  /// Check if device is currently connected to internet
  Future<bool> get isConnected async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.contains(ConnectivityResult.wifi) ||
             result.contains(ConnectivityResult.mobile) ||
             result.contains(ConnectivityResult.ethernet) ||
             result.contains(ConnectivityResult.vpn);
    } catch (e) {
      return false;
    }
  }

  /// Stream of connectivity status changes
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.map((results) =>
        results.contains(ConnectivityResult.wifi) ||
        results.contains(ConnectivityResult.mobile) ||
        results.contains(ConnectivityResult.ethernet) ||
        results.contains(ConnectivityResult.vpn));
  }

  /// Get current connectivity status
  Future<List<ConnectivityResult>> get connectivityStatus async {
    try {
      return await _connectivity.checkConnectivity();
    } catch (e) {
      return [];
    }
  }

  /// Check if connected to WiFi
  Future<bool> get isWiFi async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.contains(ConnectivityResult.wifi);
    } catch (e) {
      return false;
    }
  }

  /// Check if connected to mobile network
  Future<bool> get isMobile async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.contains(ConnectivityResult.mobile);
    } catch (e) {
      return false;
    }
  }

  /// Check if connected to Ethernet
  Future<bool> get isEthernet async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.contains(ConnectivityResult.ethernet);
    } catch (e) {
      return false;
    }
  }

  /// Check if connected to VPN
  Future<bool> get isVPN async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result.contains(ConnectivityResult.vpn);
    } catch (e) {
      return false;
    }
  }

  /// Get connection type description
  Future<String> getConnectionType() async {
    try {
      final result = await _connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.wifi)) return 'WiFi';
      if (result.contains(ConnectivityResult.mobile)) return 'Mobile';
      if (result.contains(ConnectivityResult.ethernet)) return 'Ethernet';
      if (result.contains(ConnectivityResult.bluetooth)) return 'Bluetooth';
      if (result.contains(ConnectivityResult.vpn)) return 'VPN';
      if (result.contains(ConnectivityResult.none)) return 'None';
      return 'Unknown';
    } catch (e) {
      return 'Unknown';
    }
  }
}
