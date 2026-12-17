import 'dart:math' as math;

/// Categories required by `docs/TESTING.md` for live AI evaluation (20+ weighed meals).
enum AiBenchmarkCategory { simple, mixed, polish, sauces, lowLight, noFood }

/// Single weighed-meal sample for offline evaluation of AI portion & kcal accuracy.
final class AiBenchmarkSample {
  const AiBenchmarkSample({
    required this.id,
    required this.category,
    required this.expectedIngredientCount,
    required this.matchedIngredientCount,
    required this.latencyMs,
    this.referenceGrams,
    this.estimatedGrams,
    this.referenceKcal,
    this.estimatedKcal,
    this.isMissingEstimation = false,
  });

  final String id;
  final AiBenchmarkCategory category;
  final int expectedIngredientCount;
  final int matchedIngredientCount;
  final int latencyMs;
  final double? referenceGrams;
  final double? estimatedGrams;
  final double? referenceKcal;
  final double? estimatedKcal;
  final bool isMissingEstimation;
}

/// Summary metrics computed strictly from measured [AiBenchmarkSample] observations.
final class AiBenchmarkReport {
  const AiBenchmarkReport({
    required this.sampleCount,
    required this.maeGrams,
    required this.maeKcal,
    required this.missingRate,
    required this.ingredientRecall,
    required this.medianLatencyMs,
    required this.p95LatencyMs,
  });

  final int sampleCount;
  final double? maeGrams;
  final double? maeKcal;
  final double missingRate;
  final double? ingredientRecall;
  final double? medianLatencyMs;
  final int? p95LatencyMs;
}

/// Pure domain calculator for `docs/TESTING.md` AI benchmark metrics.
abstract final class AiBenchmarkEvaluator {
  static AiBenchmarkReport evaluate(List<AiBenchmarkSample> samples) {
    if (samples.isEmpty) {
      return const AiBenchmarkReport(
        sampleCount: 0,
        maeGrams: null,
        maeKcal: null,
        missingRate: 0,
        ingredientRecall: null,
        medianLatencyMs: null,
        p95LatencyMs: null,
      );
    }

    var gramsErrSum = 0.0;
    var gramsCount = 0;
    var kcalErrSum = 0.0;
    var kcalCount = 0;
    var missingCount = 0;
    var expectedIngredients = 0;
    var matchedIngredients = 0;
    final latencies = <int>[];

    for (final sample in samples) {
      if (sample.isMissingEstimation) {
        missingCount++;
      }
      if (sample.referenceGrams != null && sample.estimatedGrams != null) {
        gramsErrSum += (sample.estimatedGrams! - sample.referenceGrams!).abs();
        gramsCount++;
      }
      if (sample.referenceKcal != null && sample.estimatedKcal != null) {
        kcalErrSum += (sample.estimatedKcal! - sample.referenceKcal!).abs();
        kcalCount++;
      }
      expectedIngredients += sample.expectedIngredientCount;
      matchedIngredients += sample.matchedIngredientCount;
      latencies.add(sample.latencyMs);
    }

    latencies.sort();
    final mid = latencies.length ~/ 2;
    final medianLatencyMs = latencies.length.isOdd
        ? latencies[mid].toDouble()
        : (latencies[mid - 1] + latencies[mid]) / 2.0;

    final p95Index = math.max(0, (0.95 * latencies.length).ceil() - 1);

    return AiBenchmarkReport(
      sampleCount: samples.length,
      maeGrams: gramsCount == 0 ? null : gramsErrSum / gramsCount,
      maeKcal: kcalCount == 0 ? null : kcalErrSum / kcalCount,
      missingRate: missingCount / samples.length,
      ingredientRecall: expectedIngredients == 0
          ? null
          : matchedIngredients / expectedIngredients,
      medianLatencyMs: medianLatencyMs,
      p95LatencyMs: latencies[p95Index],
    );
  }
}
