import 'package:drift/drift.dart';

/// Singleton local settings table (`docs/DATABASE.md`).
@DataClassName('SettingsRow')
class SettingsTable extends Table {
  @override
  String get tableName => 'settings';

  TextColumn get id => text()();
  TextColumn get locale => text().nullable()();
  TextColumn get theme => text().withDefault(const Constant('system'))();
  BoolColumn get onboardingDone =>
      boolean().withDefault(const Constant(false))();
  RealColumn get kcalGoal => real().nullable()();
  RealColumn get proteinGoalG => real().nullable()();
  RealColumn get fatGoalG => real().nullable()();
  RealColumn get carbsGoalG => real().nullable()();
  IntColumn get waterGoalMl => integer().nullable()();
  BoolColumn get aiConsentGranted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get aiAttemptDay => text().nullable()();
  IntColumn get aiAttemptCount => integer().withDefault(const Constant(0))();
  BoolColumn get crashlyticsConsentGranted =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Logged meals table indexed by `local_day`.
@DataClassName('MealRow')
@TableIndex(name: 'idx_meals_local_day', columns: {#localDay})
class MealsTable extends Table {
  @override
  String get tableName => 'meals';

  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get eatenAtUtc => text()();
  TextColumn get localDay => text()();
  TextColumn get source => text()();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Meal items table with ON DELETE CASCADE to [MealsTable] and snapshot 100g values.
@DataClassName('MealItemRow')
@TableIndex(name: 'idx_meal_items_meal_id', columns: {#mealId})
class MealItemsTable extends Table {
  @override
  String get tableName => 'meal_items';

  TextColumn get id => text()();
  TextColumn get mealId =>
      text().references(MealsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  RealColumn get grams => real()();
  RealColumn get kcal100g => real()();
  RealColumn get protein100g => real()();
  RealColumn get fat100g => real()();
  RealColumn get carbs100g => real()();
  TextColumn get foodId => text().nullable()();
  TextColumn get nutritionSource => text()();
  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local bundled food catalog (USDA FoodData Central) indexed by PL/EN names.
@DataClassName('FoodRow')
@TableIndex(name: 'idx_foods_name_en', columns: {#nameEn})
@TableIndex(name: 'idx_foods_name_pl', columns: {#namePl})
class FoodsTable extends Table {
  @override
  String get tableName => 'foods';

  TextColumn get id => text()();
  TextColumn get namePl => text()();
  TextColumn get nameEn => text()();
  RealColumn get kcal100g => real()();
  RealColumn get protein100g => real()();
  RealColumn get fat100g => real()();
  RealColumn get carbs100g => real()();
  TextColumn get source => text()();
  TextColumn get externalId => text().nullable()();
  TextColumn get provenance => text()();
  TextColumn get updatedAt => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Body weight measurements indexed by `local_day`.
@DataClassName('WeightEntryRow')
@TableIndex(name: 'idx_weight_entries_local_day', columns: {#localDay})
class WeightEntriesTable extends Table {
  @override
  String get tableName => 'weight_entries';

  TextColumn get id => text()();
  TextColumn get measuredAtUtc => text()();
  TextColumn get localDay => text()();
  RealColumn get kg => real()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Water intake entries indexed by `local_day`.
@DataClassName('WaterEntryRow')
@TableIndex(name: 'idx_water_entries_local_day', columns: {#localDay})
class WaterEntriesTable extends Table {
  @override
  String get tableName => 'water_entries';

  TextColumn get id => text()();
  TextColumn get consumedAtUtc => text()();
  TextColumn get localDay => text()();
  IntColumn get ml => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
