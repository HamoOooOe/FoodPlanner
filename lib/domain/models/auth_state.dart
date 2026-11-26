import 'package:equatable/equatable.dart';

import 'app_user.dart';

enum AuthStatus { unknown, authenticated, guest, unauthenticated }

class AuthState extends Equatable {
  const AuthState._(this.status, this.user);

  const AuthState.unknown() : this._(AuthStatus.unknown, null);
  const AuthState.guest() : this._(AuthStatus.guest, null);
  const AuthState.unauthenticated() : this._(AuthStatus.unauthenticated, null);
  const AuthState.authenticated(AppUser user)
    : this._(AuthStatus.authenticated, user);

  final AuthStatus status;
  final AppUser? user;

  bool get isGuest => status == AuthStatus.guest;
  bool get isAuthenticated => status == AuthStatus.authenticated;

  /// The uid favorites/plans are scoped by; `null` for guests.
  String? get uid => user?.uid;

  @override
  List<Object?> get props => [status, user];
}
