import 'package:equatable/equatable.dart';

import '../../../domain/models/meal.dart';
import '../../../domain/result.dart';

class BrowseFeedState extends Equatable {
  const BrowseFeedState({
    this.meals = const [],
    this.loading = true,
    this.loadingMore = false,
    this.hasMore = true,
    this.failure,
  });

  final List<Meal> meals;

  /// First page is loading.
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final Failure? failure;

  bool get isEmpty => !loading && meals.isEmpty && failure == null && !hasMore;

  BrowseFeedState copyWith({
    List<Meal>? meals,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    Failure? failure,
    bool clearFailure = false,
  }) =>
      BrowseFeedState(
        meals: meals ?? this.meals,
        loading: loading ?? this.loading,
        loadingMore: loadingMore ?? this.loadingMore,
        hasMore: hasMore ?? this.hasMore,
        failure: clearFailure ? null : (failure ?? this.failure),
      );

  @override
  List<Object?> get props => [meals, loading, loadingMore, hasMore, failure];
}
