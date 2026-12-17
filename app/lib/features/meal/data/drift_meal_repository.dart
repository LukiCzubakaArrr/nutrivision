import 'package:drift/drift.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/nutrition/nutrition_calculator.dart';
import 'package:nutrivision/features/meal/domain/meal_models.dart';
import 'package:nutrivision/features/meal/domain/meal_repository.dart';

/// Drift-backed local USDA food catalog repository.
final class DriftFoodCatalogRepository implements FoodCatalogRepository {
  const DriftFoodCatalogRepository(this._db);

  final AppDatabase _db;

  @override
  Future<List<FoodCatalogItem>> search(String query, {int limit = 25}) async {
    final trimmed = query.trim();
    final stmt = _db.select(_db.foodsTable);
    if (trimmed.isNotEmpty) {
      final pattern = '%$trimmed%';
      stmt.where((f) => f.namePl.like(pattern) | f.nameEn.like(pattern));
    }
    stmt
      ..orderBy([(f) => OrderingTerm.asc(f.nameEn)])
      ..limit(limit);
    final rows = await stmt.get();
    return rows.map(_mapFood).toList(growable: false);
  }

  @override
  Future<FoodCatalogItem?> getById(String id) async {
    final row = await (_db.select(
      _db.foodsTable,
    )..where((f) => f.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapFood(row);
  }

  @override
  Future<int> count() async {
    final countExp = _db.foodsTable.id.count();
    final query = _db.selectOnly(_db.foodsTable)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  FoodCatalogItem _mapFood(FoodRow row) {
    return FoodCatalogItem(
      id: row.id,
      namePl: row.namePl,
      nameEn: row.nameEn,
      kcal100g: row.kcal100g,
      protein100g: row.protein100g,
      fat100g: row.fat100g,
      carbs100g: row.carbs100g,
      source: row.source,
      externalId: row.externalId,
      provenance: row.provenance,
    );
  }
}

/// Drift-backed transactional meal repository (`docs/DATABASE.md`).
final class DriftMealRepository implements MealRepository {
  const DriftMealRepository(this._db);

  final AppDatabase _db;

  @override
  Future<void> saveMeal(MealRecord meal) async {
    if (meal.items.isEmpty) {
      throw ArgumentError('Meal must contain at least one item.');
    }
    for (final item in meal.items) {
      NutritionCalculator.validateGrams(item.grams);
      NutritionCalculator.validateNonNegative(item.kcal100g, 'kcal100g');
      NutritionCalculator.validateNonNegative(item.protein100g, 'protein100g');
      NutritionCalculator.validateNonNegative(item.fat100g, 'fat100g');
      NutritionCalculator.validateNonNegative(item.carbs100g, 'carbs100g');
    }

    await _db.transaction(() async {
      await _db
          .into(_db.mealsTable)
          .insertOnConflictUpdate(
            MealsTableCompanion.insert(
              id: meal.id,
              title: meal.title,
              category: meal.category.name,
              eatenAtUtc: meal.eatenAtUtc.toUtc().toIso8601String(),
              localDay: meal.localDay,
              source: meal.source.name,
              createdAt: meal.createdAtUtc.toUtc().toIso8601String(),
              updatedAt: meal.updatedAtUtc.toUtc().toIso8601String(),
            ),
          );

      await (_db.delete(
        _db.mealItemsTable,
      )..where((i) => i.mealId.equals(meal.id))).go();

      await _db.batch((batch) {
        batch.insertAll(
          _db.mealItemsTable,
          meal.items
              .map(
                (item) => MealItemsTableCompanion.insert(
                  id: item.id,
                  mealId: meal.id,
                  name: item.name,
                  grams: item.grams,
                  kcal100g: item.kcal100g,
                  protein100g: item.protein100g,
                  fat100g: item.fat100g,
                  carbs100g: item.carbs100g,
                  foodId: Value(item.foodId),
                  nutritionSource: item.nutritionSource,
                  position: item.position,
                ),
              )
              .toList(growable: false),
        );
      });
    });
  }

  @override
  Future<MealRecord?> getMealById(String id) async {
    final mealRow = await (_db.select(
      _db.mealsTable,
    )..where((m) => m.id.equals(id))).getSingleOrNull();
    if (mealRow == null) {
      return null;
    }
    final itemRows =
        await (_db.select(_db.mealItemsTable)
              ..where((i) => i.mealId.equals(id))
              ..orderBy([(i) => OrderingTerm.asc(i.position)]))
            .get();
    return _mapMeal(mealRow, itemRows);
  }

  @override
  Future<List<MealRecord>> getMealsForDay(String localDay) =>
      getMealsForDays([localDay]);

  @override
  Future<List<MealRecord>> getMealsForDays(List<String> localDays) async {
    if (localDays.isEmpty) {
      return const [];
    }
    final mealRows =
        await (_db.select(_db.mealsTable)
              ..where((m) => m.localDay.isIn(localDays))
              ..orderBy([(m) => OrderingTerm.desc(m.eatenAtUtc)]))
            .get();
    if (mealRows.isEmpty) {
      return const [];
    }
    final mealIds = mealRows.map((m) => m.id).toList(growable: false);
    final itemRows =
        await (_db.select(_db.mealItemsTable)
              ..where((i) => i.mealId.isIn(mealIds))
              ..orderBy([(i) => OrderingTerm.asc(i.position)]))
            .get();

    final grouped = <String, List<MealItemRow>>{};
    for (final row in itemRows) {
      grouped.putIfAbsent(row.mealId, () => []).add(row);
    }
    return mealRows
        .map((m) => _mapMeal(m, grouped[m.id] ?? const []))
        .toList(growable: false);
  }

  @override
  Stream<List<MealRecord>> watchMealsForDay(String localDay) {
    final mealsStream =
        (_db.select(_db.mealsTable)
              ..where((m) => m.localDay.equals(localDay))
              ..orderBy([(m) => OrderingTerm.desc(m.eatenAtUtc)]))
            .watch();
    return mealsStream.asyncMap((_) => getMealsForDay(localDay));
  }

  @override
  Future<void> deleteMeal(String id) async {
    await (_db.delete(_db.mealsTable)..where((m) => m.id.equals(id))).go();
  }

  MealRecord _mapMeal(MealRow row, List<MealItemRow> items) {
    final category = MealCategory.values.firstWhere(
      (c) => c.name == row.category,
      orElse: () => MealCategory.snack,
    );
    final source = MealSource.values.firstWhere(
      (s) => s.name == row.source,
      orElse: () => MealSource.manual,
    );
    return MealRecord(
      id: row.id,
      title: row.title,
      category: category,
      eatenAtUtc: DateTime.parse(row.eatenAtUtc).toUtc(),
      localDay: row.localDay,
      source: source,
      createdAtUtc: DateTime.parse(row.createdAt).toUtc(),
      updatedAtUtc: DateTime.parse(row.updatedAt).toUtc(),
      items: items
          .map(
            (i) => MealItem(
              id: i.id,
              mealId: i.mealId,
              name: i.name,
              grams: i.grams,
              kcal100g: i.kcal100g,
              protein100g: i.protein100g,
              fat100g: i.fat100g,
              carbs100g: i.carbs100g,
              foodId: i.foodId,
              nutritionSource: i.nutritionSource,
              position: i.position,
            ),
          )
          .toList(growable: false),
    );
  }
}
