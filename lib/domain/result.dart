import 'package:equatable/equatable.dart';

enum FailureType {
  network,
  server,
  empty,
  parse,
  storage,
  guest,
  duplicate,
  validation,
  auth,
}

enum AuthErrorKind {
  wrongPassword,
  userNotFound,
  emailInUse,
  weakPassword,
  invalidEmail,
  network,
  tooManyRequests,
  cancelled,
  unknown,
}

/// Unified failure representation across repositories.
class Failure extends Equatable implements Exception {
  const Failure({
    required this.type,
    required this.message,
    this.authKind,
  });

  const Failure.network([String message = 'No internet connection.'])
      : this(type: FailureType.network, message: message);

  const Failure.server([String message = 'The server had a problem.'])
      : this(type: FailureType.server, message: message);

  const Failure.empty([String message = 'Nothing found.'])
      : this(type: FailureType.empty, message: message);

  const Failure.parse([String message = 'Unexpected data received.'])
      : this(type: FailureType.parse, message: message);

  const Failure.storage([String message = 'Could not save data.'])
      : this(type: FailureType.storage, message: message);

  const Failure.guest([String message = 'Sign in to use this feature.'])
      : this(type: FailureType.guest, message: message);

  const Failure.duplicate([String message = 'Already added.'])
      : this(type: FailureType.duplicate, message: message);

  const Failure.validation([String message = 'Invalid value.'])
      : this(type: FailureType.validation, message: message);

  const Failure.auth(
    AuthErrorKind kind, [
    String message = 'Authentication error.',
  ])  : this(type: FailureType.auth, message: message, authKind: kind);

  final FailureType type;
  final String message;
  final AuthErrorKind? authKind;

  bool get isNetwork => type == FailureType.network;
  bool get isServer => type == FailureType.server;
  bool get isEmpty => type == FailureType.empty;
  bool get isParse => type == FailureType.parse;
  bool get isStorage => type == FailureType.storage;
  bool get isGuest => type == FailureType.guest;
  bool get isDuplicate => type == FailureType.duplicate;
  bool get isValidation => type == FailureType.validation;
  bool get isAuth => type == FailureType.auth;

  @override
  List<Object?> get props => [type, message, authKind];
}

sealed class Result<T> {
  const Result();

  const factory Result.ok(T value) = Ok<T>;
  const factory Result.err(Failure failure) = Err<T>;

  bool get isOk => this is Ok<T>;

  T? get valueOrNull => switch (this) {
    Ok<T>(:final value) => value,
    Err<T>() => null,
  };

  Failure? get failureOrNull => switch (this) {
    Ok<T>() => null,
    Err<T>(:final failure) => failure,
  };

  R when<R>({
    required R Function(T value) ok,
    required R Function(Failure failure) err,
  }) => switch (this) {
    Ok<T>(:final value) => ok(value),
    Err<T>(:final failure) => err(failure),
  };
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}
