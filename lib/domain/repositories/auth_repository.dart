import '../models/user_entity.dart';

/// Abstract contract for user authentication (Firebase Auth / guest access).
abstract interface class AuthRepository {
  /// Stream emitting changes in user authentication state.
  Stream<UserEntity?> get authStateChanges;

  /// Gets the currently authenticated user, or null if guest/unauthenticated.
  UserEntity? get currentUser;

  /// Signs in using email and password credentials.
  Future<UserEntity> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Registers a new user account with email, password, and optional display name.
  Future<UserEntity> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  });

  /// Signs in using Google OAuth credentials.
  Future<UserEntity> signInWithGoogle();

  /// Continues as an anonymous guest user.
  Future<UserEntity> signInAnonymously();

  /// Signs out the current user session.
  Future<void> signOut();

  /// Sends a password reset email to [email].
  Future<void> sendPasswordResetEmail(String email);
}
