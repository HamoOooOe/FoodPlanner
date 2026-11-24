/// Thrown by auth backends; carries an error code.
class AuthBackendException implements Exception {
  const AuthBackendException(this.code);
  final String code;
}
