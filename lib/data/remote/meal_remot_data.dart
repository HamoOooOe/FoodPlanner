import 'dart:developer';

import 'package:foodplanner/core/network/api_endpoints.dart';
import 'package:foodplanner/core/services/api/api_service.dart';
import 'package:foodplanner/domain/models/area.dart';
import 'package:foodplanner/domain/models/category.dart';
import 'package:foodplanner/domain/models/meal.dart';
import 'package:foodplanner/domain/models/meal_summary.dart';

abstract class MealRemoteData {
  /// Fetches complete details for a specific meal by [id].
  Future<Meal> getMealDetails(String id);

  /// Fetches a single random meal of the day.
  Future<Meal> getRandomMeal();

  /// Fetches meal summaries matching the given [category].
  Future<List<MealSummary>> getMealsByCategory(String category);

  /// Fetches meal summaries matching the given [area].
  Future<List<MealSummary>> getMealsByArea(String area);

  /// Fetches meal summaries matching the given [ingredient].
  Future<List<MealSummary>> getMealsByIngredient(String ingredient);

  /// Searches for meal summaries starting with the specified first [letter].
  Future<List<MealSummary>> searchByLetter(String letter);

  /// Searches for meals matching the given search query text.
  Future<List<MealSummary>> searchByName(String query);

  /// Fetches all available categories.
  Future<List<Category>> getCategories();

  /// Fetches all available culinary areas/regions.
  Future<List<Area>> getAreas();
}

class MealRemoteDataImpl implements MealRemoteData {
  final ApiService apiService;
  final ApiEndpoints apiEndpoints = ApiEndpoints();
  MealRemoteDataImpl(this.apiService);
  @override
  Future<List<Area>> getAreas() async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.list,
      queryParameters: {'a': 'list'},
    );
    final List<Area> areas = [];
    for (var item in response["meals"] as List<dynamic>) {
      areas.add(Area(name: item["strArea"] as String? ?? ''));
    }
    log(areas.toString());
    return areas;
  }

  @override
  Future<List<Category>> getCategories() async {
    final response = await apiService.get(endPoint: ApiEndpoints.categories);
    final List<Category> categories = [];
    for (var item in response["categories"] as List<dynamic>) {
      categories.add(
        Category(
          id: item["idCategory"] as String,
          name: item["strCategory"] as String,
          thumbnail: item["strCategoryThumb"] as String,
          description: item["strCategoryDescription"] as String,
        ),
      );
    }
    log(categories.toString());
    return categories;
  }

  @override
  Future<Meal> getMealDetails(String id) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.lookup,
      queryParameters: {'i': id},
    );
    final mealData = response["meals"][0] as Map<String, dynamic>;
    log(mealData.toString());

    return Meal(
      id: mealData["idMeal"] as String,
      name: mealData["strMeal"] as String,
      category: mealData["strCategory"] as String,
      area: mealData["strArea"] as String,
      instructions: mealData["strInstructions"] as String,
      thumbnail: mealData["strMealThumb"] as String,
    );
  }

  @override
  Future<List<MealSummary>> getMealsByArea(String area) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.filter,
      queryParameters: {'a': area},
    );
    final List<MealSummary> mealSummariesItem = [];
    for (var item in response["meals"] as List<dynamic>) {
      mealSummariesItem.add(
        MealSummary(
          id: item["idMeal"] as String,
          name: item["strMeal"] as String,
          thumbnail: item["strMealThumb"] as String,
        ),
      );
    }
    log(mealSummariesItem.toString());

    return mealSummariesItem;
  }

  @override
  Future<List<MealSummary>> getMealsByCategory(String category) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.filter,
      queryParameters: {'c': category},
    );
    final List<MealSummary> mealSummariesItem = [];
    for (var item in response["meals"] as List<dynamic>) {
      mealSummariesItem.add(
        MealSummary(
          id: item["idMeal"] as String,
          name: item["strMeal"] as String,
          thumbnail: item["strMealThumb"] as String,
        ),
      );
    }
    log(mealSummariesItem.toString());
    return mealSummariesItem;
  }

  @override
  Future<List<MealSummary>> getMealsByIngredient(String ingredient) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.filter,
      queryParameters: {'i': ingredient},
    );
    final List<MealSummary> mealSummariesItem = [];
    for (var item in response["meals"] as List<dynamic>) {
      mealSummariesItem.add(
        MealSummary(
          id: item["idMeal"] as String,
          name: item["strMeal"] as String,
          thumbnail: item["strMealThumb"] as String,
        ),
      );
    }
    log(mealSummariesItem.toString());
    return mealSummariesItem;
  }

  @override
  Future<Meal> getRandomMeal() async {
    final response = await apiService.get(endPoint: ApiEndpoints.random);
    final mealData = response["meals"][0];
    return Meal(
      id: mealData["idMeal"] as String,
      name: mealData["strMeal"] as String,
      category: mealData["strCategory"] as String,
      area: mealData["strArea"] as String,
      instructions: mealData["strInstructions"] as String,
      thumbnail: mealData["strMealThumb"] as String,
    );
  }

  @override
  Future<List<MealSummary>> searchByLetter(String letter) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.search,
      queryParameters: {'f': letter},
    );
    final List<MealSummary> mealSummariesItem = [];
    for (var item in response["meals"] as List<dynamic>) {
      mealSummariesItem.add(
        MealSummary(
          id: item["idMeal"] as String,
          name: item["strMeal"] as String,
          thumbnail: item["strMealThumb"] as String,
        ),
      );
    }
    log(mealSummariesItem.toString());
    return mealSummariesItem;
  }

  @override
  Future<List<MealSummary>> searchByName(String query) async {
    final response = await apiService.get(
      endPoint: ApiEndpoints.search,
      queryParameters: {'s': query},
    );
    final List<MealSummary> mealSummariesItem = [];
    for (var item in response["meals"] as List<dynamic>) {
      mealSummariesItem.add(
        MealSummary(
          id: item["idMeal"] as String,
          name: item["strMeal"] as String,
          thumbnail: item["strMealThumb"] as String,
        ),
      );
    }
    log(mealSummariesItem.toString());
    return mealSummariesItem;
  }
}
