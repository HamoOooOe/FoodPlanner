import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/failures.dart';
import '../../../core/state/view_state.dart';
import '../../../domain/models/models.dart';
import '../../../domain/repositories/repositories.dart';

/// ViewModel of the Profile tab.
///
/// * [ViewData] - a signed-in user (or the mock user until real auth lands);
/// * [ViewEmpty] - nobody signed in (guest);
/// * [ViewError] - the auth stream failed.
class ProfileCubit extends Cubit<ViewState<UserEntity>> {
  ProfileCubit(this._auth) : super(const ViewLoading<UserEntity>());

  final AuthRepository _auth;
  StreamSubscription<UserEntity?>? _subscription;

  /// Starts (or restarts) listening to the auth state.
  Future<void> load() async {
    emit(const ViewLoading<UserEntity>());
    await _subscription?.cancel();
    _subscription = _auth.authStateChanges.listen(
      (UserEntity? user) => emit(
        user == null
            ? const ViewEmpty<UserEntity>()
            : ViewData<UserEntity>(user),
      ),
      onError: (Object error) => emit(
        ViewError<UserEntity>(
          error is Failure ? error : UnknownFailure(error.toString(), error),
        ),
      ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
