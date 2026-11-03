import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/failures.dart';
import '../../../core/state/view_state.dart';
import '../../../domain/models/user_entity.dart';
import '../../../domain/repositories/auth_repository.dart';

class AuthCubit extends Cubit<ViewState<UserEntity>> {
  AuthCubit(this._authRepository) : super(const ViewEmpty<UserEntity>());

  final AuthRepository _authRepository;

  Future<void> signIn({required String email, required String password}) async {
    emit(const ViewLoading<UserEntity>());
    try {
      final UserEntity user = await _authRepository.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      emit(ViewData<UserEntity>(user));
    } on Failure catch (failure) {
      emit(ViewError<UserEntity>(failure));
    } on Object catch (error) {
      emit(
        ViewError<UserEntity>(
          UnknownFailure('An unexpected error occurred during sign in.', error),
        ),
      );
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    emit(const ViewLoading<UserEntity>());
    try {
      final UserEntity user = await _authRepository.signUpWithEmailAndPassword(
        email: email.trim(),
        password: password,
        displayName: displayName?.trim(),
      );
      emit(ViewData<UserEntity>(user));
    } on Failure catch (failure) {
      emit(ViewError<UserEntity>(failure));
    } on Object catch (error) {
      emit(
        ViewError<UserEntity>(
          UnknownFailure(
            'An unexpected error occurred during registration.',
            error,
          ),
        ),
      );
    }
  }

  Future<void> signInWithGoogle() async {
    emit(const ViewLoading<UserEntity>());
    try {
      final UserEntity user = await _authRepository.signInWithGoogle();
      emit(ViewData<UserEntity>(user));
    } on Failure catch (failure) {
      emit(ViewError<UserEntity>(failure));
    } on Object catch (error) {
      emit(
        ViewError<UserEntity>(
          UnknownFailure(
            'An unexpected error occurred during Google sign in.',
            error,
          ),
        ),
      );
    }
  }

  Future<void> continueAsGuest() async {
    emit(const ViewLoading<UserEntity>());
    try {
      final UserEntity user = await _authRepository.signInAnonymously();
      emit(ViewData<UserEntity>(user));
    } on Failure catch (failure) {
      emit(ViewError<UserEntity>(failure));
    } on Object catch (error) {
      emit(
        ViewError<UserEntity>(
          UnknownFailure(
            'An unexpected error occurred entering guest mode.',
            error,
          ),
        ),
      );
    }
  }

  Future<void> signOut() async {
    emit(const ViewLoading<UserEntity>());
    try {
      await _authRepository.signOut();
      emit(const ViewEmpty<UserEntity>());
    } on Failure catch (failure) {
      emit(ViewError<UserEntity>(failure));
    } on Object catch (error) {
      emit(
        ViewError<UserEntity>(
          UnknownFailure(
            'An unexpected error occurred during sign out.',
            error,
          ),
        ),
      );
    }
  }

  void reset() => emit(const ViewEmpty<UserEntity>());
}
