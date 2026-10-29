import 'dart:async';

import '../../core/network/failures.dart';
import '../../domain/models/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// In-memory [AuthRepository]. Accepts any email/password of 6+ characters.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({UserEntity? initialUser}) : _user = initialUser;

  UserEntity? _user;
  final StreamController<UserEntity?> _controller =
      StreamController<UserEntity?>.broadcast();

  void _set(UserEntity? user) {
    _user = user;
    _controller.add(user);
  }

  @override
  Stream<UserEntity?> get authStateChanges async* {
    yield _user;
    yield* _controller.stream;
  }

  @override
  UserEntity? get currentUser => _user;

  @override
  Future<UserEntity> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    if (password.length < 6) {
      throw const AuthFailure('Wrong email or password.', 'invalid-credential');
    }
    final user = UserEntity(
      id: 'fake-uid',
      email: email,
      displayName: 'Fake User',
    );
    _set(user);
    return user;
  }

  @override
  Future<UserEntity> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  }) async {
    if (password.length < 6) {
      throw const AuthFailure('Password is too weak.', 'weak-password');
    }
    final user = UserEntity(
      id: 'fake-uid',
      email: email,
      displayName: displayName ?? 'Fake User',
    );
    _set(user);
    return user;
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    const user = UserEntity(
      id: 'fake-google-uid',
      email: 'google.user@example.com',
      displayName: 'Google User',
    );
    _set(user);
    return user;
  }

  @override
  Future<UserEntity> signInAnonymously() async {
    const user = UserEntity(id: 'fake-guest', isAnonymous: true);
    _set(user);
    return user;
  }

  @override
  Future<void> signOut() async => _set(null);

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  Future<void> dispose() => _controller.close();
}
