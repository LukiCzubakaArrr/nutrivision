import 'dart:async';
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/ai_remote_config.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/meal_analyzer.dart';

typedef GenerativeTextInvoker = Future<String?> Function({
  required String model,
  required Content systemInstruction,
  required GenerationConfig generationConfig,
  required List<Content> contents,
});

/// Firebase AI Logic adapter backed by Gemini Developer API (`FirebaseAI.googleAI()`).
/// Enforces image validation, structured JSON response schema, 30s UI timeout,
/// and typed error mapping without automatic retries or secret/error leakage.
final class FirebaseMealAnalyzer implements MealAnalyzer {
  FirebaseMealAnalyzer({
    required this.firebaseReady,
    GenerativeTextInvoker? invoker,
  }) : _invoker = invoker ?? _defaultInvoke;

  final bool firebaseReady;
  final GenerativeTextInvoker _invoker;

  static Future<String?> _defaultInvoke({
    required String model,
    required Content systemInstruction,
    required GenerationConfig generationConfig,
    required List<Content> contents,
  }) async {
    final generativeModel = FirebaseAI.googleAI().generativeModel(
      model: model,
      systemInstruction: systemInstruction,
      generationConfig: generationConfig,
    );
    final response = await generativeModel.generateContent(contents);
    return response.text;
  }

  @override
  Future<AiMealContractResponse> analyzeMealImage(
    ProcessedMealImage image, {
    required AiRemoteConfig config,
  }) async {
    if (!firebaseReady || !config.isLiveReady) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unavailable, code: 'ai_disabled'),
      );
    }

    if ((image.mimeType != 'image/jpeg' && image.mimeType != 'image/png') ||
        image.bytes.isEmpty ||
        image.sizeBytes > ImageMimeValidator.defaultMaxBytes) {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.invalidInput, code: 'invalid_payload'),
      );
    }

    try {
      final text = await _invoker(
        model: config.aiModel,
        systemInstruction: Content.system(AiPrompts.mealAnalysisSystemPrompt),
        generationConfig: GenerationConfig(
          responseMimeType: 'application/json',
          maxOutputTokens: config.maxOutputTokens,
          responseSchema: _buildContractSchema(),
        ),
        contents: [
          Content.multi([
            const TextPart(AiPrompts.mealAnalysisUserPrompt),
            InlineDataPart(image.mimeType, image.bytes),
          ]),
        ],
      ).timeout(MealAnalyzer.uiTimeout);

      if (text == null || text.trim().isEmpty) {
        throw const AiAnalysisException(
          AppFailure(type: AppFailureType.invalidResponse, code: 'empty_text'),
        );
      }
      return AiMealContractParser.parse(text);
    } on AiAnalysisException {
      rethrow;
    } on TimeoutException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.timeout, code: 'ui_timeout'),
      );
    } on QuotaExceeded {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.quota, code: 'provider_quota'),
      );
    } on UnsupportedUserLocation {
      throw const AiAnalysisException(
        AppFailure(
          type: AppFailureType.unavailable,
          code: 'unsupported_region',
        ),
      );
    } on ServiceApiNotEnabled {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unavailable, code: 'api_not_enabled'),
      );
    } on InvalidApiKey {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unavailable, code: 'invalid_config'),
      );
    } on ServerException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unavailable, code: 'server_error'),
      );
    } on FirebaseAIException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.blocked, code: 'ai_blocked'),
      );
    } on SocketException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.offline, code: 'network_socket'),
      );
    } on HandshakeException {
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.offline, code: 'network_tls'),
      );
    } catch (e) {
      if (e.runtimeType.toString().contains('ClientException')) {
        throw const AiAnalysisException(
          AppFailure(type: AppFailureType.offline, code: 'network_client'),
        );
      }
      throw const AiAnalysisException(
        AppFailure(type: AppFailureType.unknown, code: 'unexpected'),
      );
    }
  }

  static Schema _buildContractSchema() {
    return Schema.object(
      properties: {
        'schema_version': Schema.integer(minimum: 1, maximum: 1),
        'status': Schema.enumString(enumValues: ['ok', 'no_food']),
        'meal_name': Schema.string(nullable: true),
        'ingredients': Schema.array(
          maxItems: AiMealContractParser.maxIngredients,
          items: Schema.object(
            properties: {
              'name_pl': Schema.string(),
              'search_en': Schema.string(),
              'grams': Schema.number(
                nullable: true,
                minimum: 0.1,
                maximum: AiMealContractParser.maxGrams,
              ),
              'uncertainty': Schema.enumString(
                enumValues: ['low', 'medium', 'high'],
              ),
            },
          ),
        ),
        'warnings': Schema.array(
          maxItems: AiMealContractParser.maxWarnings,
          items: Schema.string(),
        ),
      },
      optionalProperties: const ['meal_name', 'warnings'],
    );
  }
}
