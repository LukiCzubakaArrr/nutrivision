import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/features/demo/data/demo_fixtures.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';

void main() {
  group('ImageMimeValidator', () {
    test('detects JPEG and PNG magic bytes', () {
      final jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 0, 0, 0, 0]);
      final png = Uint8List.fromList([
        0x89,
        0x50,
        0x4E,
        0x47,
        0x0D,
        0x0A,
        0x1A,
        0x0A,
        0,
      ]);
      expect(ImageMimeValidator.detectMimeType(jpeg), 'image/jpeg');
      expect(ImageMimeValidator.detectMimeType(png), 'image/png');
    });

    test('rejects empty, truncated, or unsupported payloads', () {
      expect(ImageMimeValidator.detectMimeType(Uint8List(0)), isNull);
      expect(ImageMimeValidator.detectMimeType(Uint8List(4)), isNull);
      final pdf = Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0, 0, 0, 0]);
      expect(ImageMimeValidator.detectMimeType(pdf), isNull);
    });
  });

  group('DemoFixtures 3 presets', () {
    test('all 3 demo presets have valid ingredients, warnings, and totals', () {
      expect(DemoFixtures.all.length, 3);
      for (final meal in DemoFixtures.all) {
        expect(meal.ingredients, isNotEmpty);
        expect(meal.localizedTitle('pl'), isNotEmpty);
        expect(meal.localizedTitle('en'), isNotEmpty);
        expect(meal.localizedWarnings('pl'), isNotEmpty);
        expect(meal.localizedWarnings('en'), isNotEmpty);
        expect(meal.totalKcal, greaterThan(0));
      }
    });
  });
}
