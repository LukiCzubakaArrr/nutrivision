import 'dart:convert';

import 'package:nutrivision/core/errors/app_failure.dart';

/// Status returned by the AI meal photo contract v1 (`docs/AI_INTEGRATION.md`).
enum AiContractStatus { ok, noFood }

/// Heuristic uncertainty returned per ingredient (not a calibrated probability).
enum AiUncertainty { low, medium, high }

/// Typed exception thrown by AI analysis/parsing without exposing raw provider errors.
final class AiAnalysisException implements Exception {
  const AiAnalysisException(this.failure);

  final AppFailure failure;
}

/// Validated ingredient entry from AI contract v1.
final class AiContractIngredient {
  const AiContractIngredient({
    required this.namePl,
    required this.searchEn,
    required this.grams,
    required this.uncertainty,
  });

  final String namePl;
  final String searchEn;
  final double? grams;
  final AiUncertainty uncertainty;
}

/// Validated AI response matching contract `schema_version = 1`.
final class AiMealContractResponse {
  const AiMealContractResponse({
    required this.schemaVersion,
    required this.status,
    required this.mealName,
    required this.ingredients,
    required this.warnings,
  });

  final int schemaVersion;
  final AiContractStatus status;
  final String? mealName;
  final List<AiContractIngredient> ingredients;
  final List<String> warnings;
}

/// Strict validator and parser for AI contract v1 (`docs/AI_INTEGRATION.md`).
abstract final class AiMealContractParser {
  static const int supportedSchemaVersion = 1;
  static const int maxIngredients = 15;
  static const int maxWarnings = 5;
  static const int maxNameLength = 120;
  static const int maxWarningLength = 240;
  static const double maxGrams = 5000.0;

  /// Parses raw JSON text into a validated [AiMealContractResponse].
  /// Throws [AiAnalysisException] with [AppFailureType.invalidResponse] on any violation.
  static AiMealContractResponse parse(String rawText) {
    final trimmed = rawText.trim();
    if (trimmed.isEmpty) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidResponse, code: 'empty_body'),
      );
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(trimmed);
    } on FormatException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidResponse, code: 'invalid_json'),
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidResponse, code: 'not_object'),
      );
    }

    final version = decoded['schema_version'];
    if (version != supportedSchemaVersion) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'unsupported_schema',
        ),
      );
    }

    final rawStatus = decoded['status'];
    final status = switch (rawStatus) {
      'ok' => AiContractStatus.ok,
      'no_food' => AiContractStatus.noFood,
      _ => throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'invalid_status',
        ),
      ),
    };

    final rawMealName = decoded['meal_name'];
    String? mealName;
    if (rawMealName != null) {
      if (rawMealName is! String) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'invalid_meal_name',
          ),
        );
      }
      final nameTrimmed = rawMealName.trim();
      if (nameTrimmed.length > maxNameLength) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'meal_name_too_long',
          ),
        );
      }
      mealName = nameTrimmed.isEmpty ? null : nameTrimmed;
    }

    final rawIngredients = decoded['ingredients'];
    if (rawIngredients is! List<dynamic>) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'missing_ingredients',
        ),
      );
    }
    if (rawIngredients.length > maxIngredients) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'too_many_ingredients',
        ),
      );
    }

    final ingredients = rawIngredients
        .map(_parseIngredient)
        .toList(growable: false);

    if (status == AiContractStatus.noFood && ingredients.isNotEmpty) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'no_food_with_items',
        ),
      );
    }
    if (status == AiContractStatus.ok &&
        (mealName == null || ingredients.isEmpty)) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidResponse, code: 'ok_empty_meal'),
      );
    }

    final warnings = _parseWarnings(decoded['warnings']);

    return AiMealContractResponse(
      schemaVersion: supportedSchemaVersion,
      status: status,
      mealName: mealName,
      ingredients: ingredients,
      warnings: warnings,
    );
  }

  static AiContractIngredient _parseIngredient(Object? raw) {
    if (raw is! Map<String, dynamic>) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'invalid_ingredient',
        ),
      );
    }

    final namePl = _requireBoundedString(
      raw['name_pl'],
      field: 'name_pl',
      maxLength: maxNameLength,
    );
    final searchEn = _requireBoundedString(
      raw['search_en'],
      field: 'search_en',
      maxLength: maxNameLength,
    );

    final rawGrams = raw['grams'];
    double? grams;
    if (rawGrams != null) {
      if (rawGrams is! num) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'invalid_grams_type',
          ),
        );
      }
      final g = rawGrams.toDouble();
      if (!g.isFinite || g <= 0 || g > maxGrams) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'grams_out_of_range',
          ),
        );
      }
      grams = g;
    }

    final uncertainty = switch (raw['uncertainty']) {
      'low' => AiUncertainty.low,
      'medium' => AiUncertainty.medium,
      'high' => AiUncertainty.high,
      _ => throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'invalid_uncertainty',
        ),
      ),
    };

    return AiContractIngredient(
      namePl: namePl,
      searchEn: searchEn,
      grams: grams,
      uncertainty: uncertainty,
    );
  }

  static List<String> _parseWarnings(Object? rawWarnings) {
    if (rawWarnings == null) {
      return const [];
    }
    if (rawWarnings is! List<dynamic>) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'invalid_warnings',
        ),
      );
    }
    if (rawWarnings.length > maxWarnings) {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'too_many_warnings',
        ),
      );
    }
    final result = <String>[];
    for (final entry in rawWarnings) {
      if (entry is! String) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'invalid_warning_item',
          ),
        );
      }
      final t = entry.trim();
      if (t.length > maxWarningLength) {
        throw const AiAnalysisException(
          AppFailure(
            type: AppFailureType.invalidResponse,
            code: 'warning_too_long',
          ),
        );
      }
      if (t.isNotEmpty) {
        result.add(t);
      }
    }
    return List<String>.unmodifiable(result);
  }

  static String _requireBoundedString(
    Object? raw, {
    required String field,
    required int maxLength,
  }) {
    if (raw is! String) {
      throw AiAnalysisException(
        AppFailure(
          type: AppFailureType.invalidResponse,
          code: 'invalid_$field',
        ),
      );
    }
    final trimmed = raw.trim();
    if (trimmed.isEmpty || trimmed.length > maxLength) {
      throw AiAnalysisException(
        AppFailure(type: AppFailureType.invalidResponse, code: 'bounds_$field'),
      );
    }
    return trimmed;
  }
}
