/// Base sealed class for all typed application failures.
///
/// Satisfies Strict Coding Law #2: "Every feature state must explicitly expose:
/// Loading, Data, Empty, or Error (with a typed failure)."
sealed class Failure {
  const Failure(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() =>
      '$runtimeType: $message${cause != null ? ' (Cause: $cause)' : ''}';
}

/// Failure thrown when remote API / HTTP call returns an error.
final class ServerFailure extends Failure {
  const ServerFailure(super.message, [this.statusCode, super.cause]);

  final int? statusCode;
}

/// Failure thrown when device lacks network connectivity.
final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'No internet connection. Please check your network.',
    super.cause,
  ]);
}

/// Failure thrown when local database (Drift/cache) operations fail.
final class CacheFailure extends Failure {
  const CacheFailure(super.message, [super.cause]);
}

/// Failure thrown when authentication/authorization operations fail.
final class AuthFailure extends Failure {
  const AuthFailure(super.message, [this.code, super.cause]);

  final String? code;
}

/// Failure thrown when a requested resource is not found.
final class NotFoundFailure extends Failure {
  const NotFoundFailure([
    super.message = 'Requested resource was not found.',
    super.cause,
  ]);
}

/// Failure thrown when validation fails.
final class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.cause]);
}

/// Fallback failure for unexpected exceptions.
final class UnknownFailure extends Failure {
  const UnknownFailure([
    super.message = 'An unexpected error occurred. Please try again.',
    super.cause,
  ]);
}
