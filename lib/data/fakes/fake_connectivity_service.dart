import 'dart:async';

import '../../core/connectivity/connectivity_status.dart';

/// Fake [ConnectivityService]; call [setStatus] to simulate going offline.
class FakeConnectivityService implements ConnectivityService {
  FakeConnectivityService({
    ConnectivityStatus initial = ConnectivityStatus.connected,
  }) : _status = initial;

  ConnectivityStatus _status;
  final StreamController<ConnectivityStatus> _controller =
      StreamController<ConnectivityStatus>.broadcast();

  void setStatus(ConnectivityStatus status) {
    _status = status;
    _controller.add(status);
  }

  @override
  Stream<ConnectivityStatus> get onStatusChange => _controller.stream;

  @override
  Future<bool> get isConnected async => _status == ConnectivityStatus.connected;

  Future<void> dispose() => _controller.close();
}
