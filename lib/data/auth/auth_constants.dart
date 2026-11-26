import '../../domain/result.dart';

/// Centralized authentication constants, keys, and error mappings.
abstract final class AuthConstants {
  /// Google OAuth Web Client ID for Android Firebase Authentication.
  static const googleServerClientId =
      '115235737148-nel8277dsicp2frf9065jr8pqqjpp6ut.apps.googleusercontent.com';

  // Storage keys
  static const localSessionKey = 'local_auth_session';
  static const localAccountsKey = 'local_auth_accounts';

  // Firebase & Auth Error Codes
  static const wrongPassword = 'wrong-password';
  static const invalidCredential = 'invalid-credential';
  static const invalidLoginCredentials = 'invalid-login-credentials';
  static const userNotFound = 'user-not-found';
  static const emailAlreadyInUse = 'email-already-in-use';
  static const weakPassword = 'weak-password';
  static const invalidEmail = 'invalid-email';
  static const networkRequestFailed = 'network-request-failed';
  static const tooManyRequests = 'too-many-requests';
  static const cancelled = 'cancelled';
  static const canceled = 'canceled';
  static const popupClosedByUser = 'popup-closed-by-user';
  static const googleNotConfigured = 'google-not-configured';
  static const unknown = 'unknown';

  // Min password length for local auth fallback
  static const minPasswordLength = 8;
}

/// Maps Firebase and auth backend error codes to friendly typed failures.
Failure mapAuthErrorCode(String code) => switch (code) {
  AuthConstants.wrongPassword ||
  AuthConstants.invalidCredential ||
  AuthConstants.invalidLoginCredentials =>
    const Failure.auth(AuthErrorKind.wrongPassword, 'Wrong email or password.'),
  AuthConstants.userNotFound => const Failure.auth(
    AuthErrorKind.userNotFound,
    'No account found for this email.',
  ),
  AuthConstants.emailAlreadyInUse => const Failure.auth(
    AuthErrorKind.emailInUse,
    'This email is already registered.',
  ),
  AuthConstants.weakPassword => const Failure.auth(
    AuthErrorKind.weakPassword,
    'Password is too weak. Use at least 8 characters.',
  ),
  AuthConstants.invalidEmail => const Failure.auth(
    AuthErrorKind.invalidEmail,
    'That email address is not valid.',
  ),
  AuthConstants.networkRequestFailed => const Failure.auth(
    AuthErrorKind.network,
    'No internet connection.',
  ),
  AuthConstants.tooManyRequests => const Failure.auth(
    AuthErrorKind.tooManyRequests,
    'Too many attempts. Please wait a bit and try again.',
  ),
  AuthConstants.cancelled ||
  AuthConstants.canceled ||
  AuthConstants.popupClosedByUser => const Failure.auth(
    AuthErrorKind.cancelled,
    'Sign-in was cancelled.',
  ),
  AuthConstants.googleNotConfigured => const Failure.auth(
    AuthErrorKind.unknown,
    'Google Sign-In needs the Firebase project to be configured.',
  ),
  _ => const Failure.auth(
    AuthErrorKind.unknown,
    'Something went wrong. Try again.',
  ),
};
