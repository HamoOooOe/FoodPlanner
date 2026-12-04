import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/models/app_user.dart';
import 'auth_backend.dart';
import 'auth_backend_exception.dart';
import '../../core/constants/auth_constants.dart';

/// Firebase implementation of [AuthBackend] using [fb.FirebaseAuth] and [GoogleSignIn].
class FirebaseAuthBackend implements AuthBackend {
  FirebaseAuthBackend([fb.FirebaseAuth? auth])
    : _auth = auth ?? fb.FirebaseAuth.instance;

  final fb.FirebaseAuth _auth;
  bool _googleReady = false;

  AppUser _map(fb.User u) => AppUser(
    uid: u.uid,
    displayName: u.displayName ?? '',
    email: u.email ?? '',
  );

  Future<T> _wrap<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on fb.FirebaseAuthException catch (e) {
      throw AuthBackendException(e.code);
    }
  }

  @override
  Future<AppUser?> restore() async {
    final user = await _auth.authStateChanges().first;
    return user == null ? null : _map(user);
  }

  @override
  Future<AppUser> signUp(String name, String email, String password) =>
      _wrap(() async {
        final cred = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        await cred.user!.updateDisplayName(name);
        await cred.user!.reload();
        return _map(_auth.currentUser ?? cred.user!);
      });

  @override
  Future<AppUser> signIn(String email, String password) => _wrap(() async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _map(cred.user!);
  });

  @override
  Future<AppUser> signInWithGoogle() => _wrap(() async {
    try {
      if (!_googleReady) {
        await GoogleSignIn.instance.initialize(
          serverClientId: AuthConstants.googleServerClientId,
        );
        _googleReady = true;
      }
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw const AuthBackendException(AuthConstants.googleNotConfigured);
      }
      final credential = fb.GoogleAuthProvider.credential(idToken: idToken);
      final cred = await _auth.signInWithCredential(credential);
      return _map(cred.user!);
    } on GoogleSignInException catch (e) {
      throw AuthBackendException(
        e.code == GoogleSignInExceptionCode.canceled
            ? AuthConstants.cancelled
            : AuthConstants.unknown,
      );
    }
  });

  @override
  Future<void> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
    } catch (_) {}
    await _auth.signOut();
  }
}
