/// Centralized authentication constants, keys, and error codes.
abstract final class AuthConstants {
  /// Google OAuth Web Client ID for Android Firebase Authentication.
  static const googleServerClientId =
      '115235737148-nel8277dsicp2frf9065jr8pqqjpp6ut.apps.googleusercontent.com';

  // Storage keys
  static const localSessionKey = 'local_auth_session';
  static const localAccountsKey = 'local_auth_accounts';
  static const guestKey = 'is_guest';
  static const userKey = 'user_snapshot';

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
