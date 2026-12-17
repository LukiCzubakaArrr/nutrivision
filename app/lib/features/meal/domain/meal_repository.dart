import 'package:nutrivision/features/meal/domain/meal_models.dart';

/// Abstract contract for local food catalog queries and transactional meal CRUD.
abstract interface class FoodCatalogRepository {
  Future<List<FoodCatalogItem>> search(String query, {int limit = 25});
  Future<FoodCatalogItem?> getById(String id);
  Future<int> count();
}

abstract interface class MealRepository {
  Future<void> saveMeal(MealRecord meal);
  Future<MealRecord?> getMealById(String id);
  Future<List<MealRecord>> getMealsForDay(String localDay);
  Future<List<MealRecord>> getMealsForDays(List<String> localDays);
  Stream<List<MealRecord>> watchMealsForDay(String localDay);
  Future<void> deleteMeal(String id);
}
