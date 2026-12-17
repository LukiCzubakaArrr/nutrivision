import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/features/demo/data/demo_fixtures.dart';

void main() {
  group('DemoFixtures nutrition calculation', () {
    test(
      'calculates per-ingredient and total calories and macros accurately',
      () {
        const meal = DemoFixtures.sampleChickenRiceMeal;
        final chicken = meal.ingredients.first;

        expect(chicken.kcal, closeTo(247.5, 0.001));
        expect(chicken.proteinG, closeTo(46.5, 0.001));
        expect(chicken.fatG, closeTo(5.355, 0.001));
        expect(chicken.carbsG, closeTo(0.0, 0.001));

        expect(meal.totalKcal, closeTo(523.5, 0.001));
        expect(meal.totalProteinG, closeTo(54.198, 0.001));
        expect(meal.totalFatG, closeTo(6.351, 0.001));
        expect(meal.totalCarbsG, closeTo(59.376, 0.001));
      },
    );

    test('provides localized PL and EN titles', () {
      const meal = DemoFixtures.sampleChickenRiceMeal;
      expect(meal.localizedTitle('pl'), 'Kurczak z ryżem i brokułami');
      expect(meal.localizedTitle('en'), 'Chicken with Rice & Broccoli');
    });
  });
}
