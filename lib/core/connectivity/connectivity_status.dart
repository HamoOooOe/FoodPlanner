/// Represents network connectivity state across the application.
enum ConnectivityStatus {
  connected,
  disconnected,
  unknown,
}

/// Abstract contract for checking and monitoring network connectivity.
abstract interface class ConnectivityService {
  /// Stream emitting connectivity state changes.
  Stream<ConnectivityStatus> get onStatusChange;

  /// Returns true if currently connected to the internet.
  Future<bool> get isConnected;
}
