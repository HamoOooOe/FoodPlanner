import '../models/app_user.dart';
import '../models/auth_state.dart';
import '../result.dart';

abstract class AuthRepository {
  /// Emits the current state first, then every change.
  Stream<AuthState> get authStateChanges;
  AuthState get currentState;

  /// Restores the persisted session. Call once at startup.
  Future<AuthState> init();
  Future<Result<AppUser>> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  });
  Future<Result<AppUser>> signInWithGoogle();
  Future<void> continueAsGuest();
  Future<void> signOut();
}
