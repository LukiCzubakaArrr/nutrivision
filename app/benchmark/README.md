# AI Meal Benchmark Protocol (20+ Weighed Meals)

Aligned with `docs/TESTING.md` and `docs/SECURITY.md`.

## Status
- **Offline evaluator**: implemented and unit-tested (`lib/features/meal/domain/ai_benchmark.dart`).
- **Live 20-meal AI run**: **not yet executed** (blocked in Stage 5/7 because Firebase project configuration is absent and Gemini Developer API Free Tier forbids public client use in EEA/Poland without billing).
- **Important**: never fabricate accuracy or latency numbers prior to executing real measurements.

## Required Sample Coverage (>= 20 weighed dishes)
1. Simple single-ingredient dishes (4+ samples)
2. Mixed multi-ingredient plates (4+ samples)
3. Polish regional dishes, e.g., pierogi, schabowy, zupy (4+ samples)
4. Sauces, dressings, and hidden fats (3+ samples)
5. Low-light or difficult angles (3+ samples)
6. Non-food scenes expecting `no_food` outcome (2+ samples)

## Recorded Metrics per Sample (zero personal data)
- `id` & `category`
- `referenceGrams` (kitchen scale g) & `referenceKcal`
- `estimatedGrams` & `estimatedKcal` (from matched USDA values)
- `expectedIngredientCount` vs `matchedIngredientCount`
- `isMissingEstimation` (null grams / unestimated / error)
- `latencyMs`

