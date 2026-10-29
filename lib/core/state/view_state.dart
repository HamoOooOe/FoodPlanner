import 'package:equatable/equatable.dart';

import '../network/failures.dart';

/// Shared state shape for every feature Cubit (Strict Coding Law #2).
///
/// A screen switches exhaustively over the four cases:
///
/// ```dart
/// switch (state) {
///   ViewLoading<Meal>() => const AppLoadingIndicator(),
///   ViewData<Meal>(:final data) => MealCard(meal: data),
///   ViewEmpty<Meal>() => const AppEmptyWidget(...),
///   ViewError<Meal>(:final failure) => AppErrorWidget(...),
/// }
/// ```
sealed class ViewState<T> extends Equatable {
  const ViewState();

  @override
  List<Object?> get props => const <Object?>[];
}

/// Work is in flight and there is nothing to show yet.
final class ViewLoading<T> extends ViewState<T> {
  const ViewLoading();
}

/// Loaded successfully with a non-empty [data].
final class ViewData<T> extends ViewState<T> {
  const ViewData(this.data);

  final T data;

  @override
  List<Object?> get props => <Object?>[data];
}

/// Loaded successfully but there is nothing to show.
final class ViewEmpty<T> extends ViewState<T> {
  const ViewEmpty();
}

/// Failed with a typed [Failure].
final class ViewError<T> extends ViewState<T> {
  const ViewError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => <Object?>[failure];
}
