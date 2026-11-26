import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_planner/core/router/routes.dart';
import 'package:food_planner/domain/repositories/repositories.dart';

import '../../../../domain/models/auth_state.dart';
import '../../../../domain/models/auth_status.dart';

class SplashCubit extends Cubit<String?> {
  SplashCubit(
    this._auth, {
    this.minDuration = const Duration(milliseconds: 2500),
    this.fallbackAfter = const Duration(seconds: 6),
  }) : super(null);

  final AuthRepository _auth;
  final Duration minDuration;

  /// If restoring the session is slow, stop waiting and use the current state.
  final Duration fallbackAfter;

  static String destinationFor(AuthState state) => switch (state.status) {
    AuthStatus.authenticated || AuthStatus.guest => Routes.home,
    AuthStatus.unauthenticated || AuthStatus.unknown => Routes.login,
  };

  Future<void> start() async {
    final minimum = Future<void>.delayed(minDuration);
    final restored = _auth.init().timeout(
      fallbackAfter,
      onTimeout: () => _auth.currentState,
    );
    final results = await Future.wait<Object?>([minimum, restored]);
    if (!isClosed) emit(destinationFor(results[1] as AuthState));
  }
}
