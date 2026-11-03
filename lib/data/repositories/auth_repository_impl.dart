import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../core/network/failures.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.firebaseAuth,
    GoogleSignIn? googleSignIn,
    FlutterSecureStorage? secureStorage,
  }) : googleSignIn = googleSignIn ?? GoogleSignIn(),
       secureStorage = secureStorage ?? const FlutterSecureStorage();

  final FirebaseAuth firebaseAuth;
  final GoogleSignIn? googleSignIn;
  final FlutterSecureStorage? secureStorage;

  static const String _keyUserId = 'auth_user_id';
  static const String _keyIsGuest = 'auth_is_guest';

  UserEntity _mapUser(User user) {
    return UserEntity(
      id: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
      isAnonymous: user.isAnonymous,
    );
  }

  AuthFailure _mapAuthException(FirebaseAuthException e) {
    final String message = switch (e.code) {
      'user-not-found' => 'No account found with this email address.',
      'wrong-password' => 'Incorrect password. Please try again.',
      'invalid-credential' => 'Invalid email or password.',
      'email-already-in-use' =>
        'An account already exists with this email address.',
      'invalid-email' => 'The email address provided is invalid.',
      'weak-password' =>
        'The password is too weak. Must be at least 6 characters.',
      'user-disabled' => 'This user account has been disabled.',
      'too-many-requests' =>
        'Too many attempts. Please wait a moment and try again.',
      'network-request-failed' =>
        'Network error. Please check your internet connection.',
      _ => e.message ?? 'Authentication failed. Please try again.',
    };
    return AuthFailure(message, e.code, e);
  }

  Future<void> _persistSession(UserEntity user) async {
    try {
      await secureStorage?.write(key: _keyUserId, value: user.id);
      await secureStorage?.write(
        key: _keyIsGuest,
        value: user.isAnonymous.toString(),
      );
    } catch (_) {
      // Storage failure shouldn't crash the session
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return firebaseAuth.authStateChanges().map(
      (User? user) => user == null ? null : _mapUser(user),
    );
  }

  @override
  UserEntity? get currentUser {
    final User? user = firebaseAuth.currentUser;
    return user == null ? null : _mapUser(user);
  }

  @override
  Future<UserEntity> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential = await firebaseAuth
          .signInWithEmailAndPassword(email: email.trim(), password: password);
      final User? user = credential.user;
      if (user == null) {
        throw const AuthFailure(
          'Sign in failed: no user returned.',
          'null-user',
        );
      }
      final UserEntity entity = _mapUser(user);
      await _persistSession(entity);
      return entity;
    } on FirebaseAuthException catch (e) {
      throw _mapAuthException(e);
    } on Failure {
      rethrow;
    } on Object catch (error) {
      throw UnknownFailure(
        'An unexpected error occurred during sign in.',
        error,
      );
    }
  }

  @override
  Future<UserEntity> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final UserCredential credential = await firebaseAuth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );
      final User? user = credential.user;
      if (user == null) {
        throw const AuthFailure(
          'Registration failed: no user returned.',
          'null-user',
        );
      }

      if (displayName != null && displayName.trim().isNotEmpty) {
        await user.updateDisplayName(displayName.trim());
        await user.reload();
      }

      final UserEntity entity = _mapUser(firebaseAuth.currentUser ?? user);
      await _persistSession(entity);
      return entity;
    } on FirebaseAuthException catch (e) {
      throw _mapAuthException(e);
    } on Failure {
      rethrow;
    } on Object catch (error) {
      throw UnknownFailure(
        'An unexpected error occurred during registration.',
        error,
      );
    }
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      if (googleSignIn == null) {
        throw const AuthFailure(
          'Google Sign-In is not supported on this platform.',
          'unsupported',
        );
      }

      final GoogleSignInAccount? googleUser = await googleSignIn!.signIn();
      if (googleUser == null) {
        throw const AuthFailure(
          'Google sign in was cancelled by the user.',
          'cancelled',
        );
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential result = await firebaseAuth.signInWithCredential(
        credential,
      );
      final User? user = result.user;
      if (user == null) {
        throw const AuthFailure(
          'Google sign in failed: no user returned.',
          'null-user',
        );
      }

      final UserEntity entity = _mapUser(user);
      await _persistSession(entity);
      return entity;
    } on FirebaseAuthException catch (e) {
      throw _mapAuthException(e);
    } on Failure {
      rethrow;
    } on Object catch (error) {
      throw UnknownFailure(
        'An unexpected error occurred during Google sign in.',
        error,
      );
    }
  }

  @override
  Future<UserEntity> signInAnonymously() async {
    try {
      final UserCredential credential = await firebaseAuth.signInAnonymously();
      final User? user = credential.user;
      if (user == null) {
        throw const AuthFailure(
          'Guest sign in failed: no user returned.',
          'null-user',
        );
      }
      final UserEntity entity = _mapUser(user);
      await _persistSession(entity);
      return entity;
    } on FirebaseAuthException catch (e) {
      throw _mapAuthException(e);
    } on Failure {
      rethrow;
    } on Object catch (error) {
      throw UnknownFailure(
        'An unexpected error occurred entering guest mode.',
        error,
      );
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait(<Future<void>>[
        firebaseAuth.signOut(),
        if (googleSignIn != null) googleSignIn!.signOut(),
        if (secureStorage != null) secureStorage!.deleteAll(),
      ]);
    } on Object catch (error) {
      throw UnknownFailure(
        'An unexpected error occurred during sign out.',
        error,
      );
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _mapAuthException(e);
    } on Object catch (error) {
      throw UnknownFailure(
        'Failed to send password reset email. Please try again.',
        error,
      );
    }
  }
}
