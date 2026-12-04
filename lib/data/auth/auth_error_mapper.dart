import '../../core/constants/auth_constants.dart';
import '../../domain/result.dart';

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
