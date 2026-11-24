import '../../domain/models/user_and_plan.dart';

export 'auth_backend_exception.dart';
export 'auth_constants.dart';
export 'firebase_auth_backend.dart';
export 'local_auth_backend.dart';

/// The identity provider contract behind [AuthRepositoryImpl].
abstract class AuthBackend {
  /// The user restored from the persisted session, if any.
  Future<AppUser?> restore();

  /// Signs up a new user with name, email, and password.
  Future<AppUser> signUp(String name, String email, String password);

  /// Signs in an existing user with email and password.
  Future<AppUser> signIn(String email, String password);

  /// Signs in or registers via Google.
  Future<AppUser> signInWithGoogle();

  /// Ends the current authentication session.
  Future<void> signOut();
}
