import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:nutrivision/core/database/app_database.dart';

/// Seeds the bundled local USDA food catalog into Drift in a single transaction.
final class FoodCatalogSeeder {
  const FoodCatalogSeeder(this._db);

  static const String defaultAssetPath = 'assets/foods/usda_core_v1.json';

  final AppDatabase _db;

  /// Loads catalog JSON from [bundle] (or [rootBundle]) and upserts all entries.
  Future<int> seedFromAsset({
    AssetBundle? bundle,
    String assetPath = defaultAssetPath,
    required DateTime nowUtc,
  }) async {
    final effectiveBundle = bundle ?? rootBundle;
    final rawJson = await effectiveBundle.loadString(assetPath);
    return seedFromJsonString(rawJson, nowUtc: nowUtc);
  }

  /// Parses [rawJson] and upserts all catalog rows inside one transaction.
  Future<int> seedFromJsonString(
    String rawJson, {
    required DateTime nowUtc,
  }) async {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final source = decoded['source'] as String;
    final license = decoded['license'] as String;
    final version = decoded['version'] as String;
    final foodsList = decoded['foods'] as List<dynamic>;
    final provenance = '$source v$version ($license)';
    final timestamp = nowUtc.toUtc().toIso8601String();

    final companions = foodsList
        .cast<Map<String, dynamic>>()
        .map(
          (item) => FoodsTableCompanion.insert(
            id: item['id'] as String,
            namePl: item['name_pl'] as String,
            nameEn: item['name_en'] as String,
            kcal100g: (item['kcal_100g'] as num).toDouble(),
            protein100g: (item['protein_100g'] as num).toDouble(),
            fat100g: (item['fat_100g'] as num).toDouble(),
            carbs100g: (item['carbs_100g'] as num).toDouble(),
            source: source,
            externalId: Value(item['external_id'] as String?),
            provenance: provenance,
            updatedAt: timestamp,
          ),
        )
        .toList(growable: false);

    await _db.transaction(() async {
      await _db.batch((batch) {
        batch.insertAllOnConflictUpdate(_db.foodsTable, companions);
      });
    });
    return companions.length;
  }
}
