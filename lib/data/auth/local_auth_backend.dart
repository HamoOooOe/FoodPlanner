import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import '../../domain/models/app_user.dart';
import '../storage/secure_store.dart';
import 'auth_backend.dart';
import 'auth_backend_exception.dart';
import '../../core/constants/auth_constants.dart';

/// Offline development fallback used only when Firebase is not configured.
/// Accounts live in secure storage as a salted SHA-256 hash.
class LocalAuthBackend implements AuthBackend {
  LocalAuthBackend(this._store);

  final SecureStore _store;

  String _hash(String salt, String password) =>
      sha256.convert(utf8.encode('$salt:$password')).toString();

  Future<Map<String, dynamic>> _accounts() async {
    final raw = await _store.read(AuthConstants.localAccountsKey);
    return raw == null ? {} : Map<String, dynamic>.from(jsonDecode(raw) as Map);
  }

  Future<void> _saveSession(AppUser u) =>
      _store.write(AuthConstants.localSessionKey, jsonEncode(u.toJson()));

  @override
  Future<AppUser?> restore() async {
    final raw = await _store.read(AuthConstants.localSessionKey);
    if (raw == null) return null;
    try {
      return AppUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<AppUser> signUp(String name, String email, String password) async {
    final key = email.trim().toLowerCase();
    final accounts = await _accounts();
    if (accounts.containsKey(key)) {
      throw const AuthBackendException(AuthConstants.emailAlreadyInUse);
    }
    if (password.length < AuthConstants.minPasswordLength) {
      throw const AuthBackendException(AuthConstants.weakPassword);
    }
    final salt = base64Url.encode(
      List.generate(12, (_) => Random.secure().nextInt(256)),
    );
    final uid =
        'local-${sha256.convert(utf8.encode(key)).toString().substring(0, 16)}';
    accounts[key] = {
      'uid': uid,
      'name': name,
      'salt': salt,
      'hash': _hash(salt, password),
    };
    await _store.write(AuthConstants.localAccountsKey, jsonEncode(accounts));
    final user = AppUser(uid: uid, displayName: name, email: key);
    await _saveSession(user);
    return user;
  }

  @override
  Future<AppUser> signIn(String email, String password) async {
    final key = email.trim().toLowerCase();
    final account = (await _accounts())[key] as Map<String, dynamic>?;
    if (account == null) {
      throw const AuthBackendException(AuthConstants.userNotFound);
    }
    if (_hash(account['salt'] as String, password) != account['hash']) {
      throw const AuthBackendException(AuthConstants.wrongPassword);
    }
    final user = AppUser(
      uid: account['uid'] as String,
      displayName: account['name'] as String,
      email: key,
    );
    await _saveSession(user);
    return user;
  }

  @override
  Future<AppUser> signInWithGoogle() async =>
      throw const AuthBackendException(AuthConstants.googleNotConfigured);

  @override
  Future<void> signOut() => _store.delete(AuthConstants.localSessionKey);
}
