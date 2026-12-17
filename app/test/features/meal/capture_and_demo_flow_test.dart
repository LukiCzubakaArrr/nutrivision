import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/app.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/core/clock/app_clock.dart';
import 'package:nutrivision/core/database/app_database.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/media_capture.dart';
import 'package:nutrivision/features/meal/presentation/meal_editor_screen.dart';
import 'package:nutrivision/features/settings/data/drift_settings_repository.dart';
import 'package:nutrivision/features/settings/domain/app_settings.dart';

/// 1x1 transparent synthetic PNG (no real photos used in tests).
final Uint8List _syntheticPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8AAAAASUVORK5CYII=',
);

final class _FixedClock implements AppClock {
  const _FixedClock(this._now);
  final DateTime _now;
  @override
  DateTime now() => _now;
}

final class _FakeCameraSession implements CameraSession {
  _FakeCameraSession(this.status, {this.pictureBytes});
  final CameraReadyStatus status;
  final Uint8List? pictureBytes;

  @override
  Future<CameraReadyStatus> initialize() async => status;

  @override
  Future<Uint8List?> takePictureBytes() async => pictureBytes;

  @override
  Future<void> dispose() async {}
}

final class _FakeGalleryPicker implements GalleryPickerService {
  _FakeGalleryPicker(this._queue);
  final List<Uint8List?> _queue;

  @override
  Future<Uint8List?> pickImageBytes() async {
    if (_queue.isEmpty) {
      return null;
    }
    return _queue.removeAt(0);
  }
}

final class _FakeImageProcessor implements ImageProcessor {
  @override
  Future<ProcessedMealImage> processBytes(
    Uint8List rawBytes, {
    int maxSide = ImageMimeValidator.defaultMaxSide,
    int targetBytes = ImageMimeValidator.defaultTargetBytes,
    int maxBytes = ImageMimeValidator.defaultMaxBytes,
  }) async {
    final mime = ImageMimeValidator.detectMimeType(rawBytes);
    if (mime == null) {
      throw const MediaProcessingException(
        AppFailure(type: AppFailureType.invalidInput, code: 'invalid'),
      );
    }
    return ProcessedMealImage(
      bytes: rawBytes,
      mimeType: mime,
      width: 640,
      height: 480,
    );
  }
}

void main() {
  setUpAll(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  testWidgets(
    'Camera permission denial routes to gallery/manual and gallery handles cancel & invalid file',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      final galleryPicker = _FakeGalleryPicker([
        null, // 1st pick: cancelled
        Uint8List.fromList([1, 2, 3, 4, 5, 6, 7, 8]), // 2nd pick: corrupt bytes
        _syntheticPng, // 3rd pick: valid synthetic PNG
      ]);

      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
              initialAppSettingsProvider.overrideWithValue(
                const AppSettings(localeCode: 'en', onboardingDone: true),
              ),
              imageProcessorProvider.overrideWithValue(_FakeImageProcessor()),
              galleryPickerServiceProvider.overrideWithValue(galleryPicker),
              cameraSessionFactoryProvider.overrideWithValue(
                () => _FakeCameraSession(CameraReadyStatus.permissionDenied),
              ),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        // Go to Add -> Take Meal Photo.
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Take Meal Photo'));
        await tester.pumpAndSettle();

        // Contextual camera prompt appears first.
        expect(find.text('Camera access'), findsOneWidget);
        await tester.tap(find.text('Open camera'));
        await tester.pumpAndSettle();

        // Permission denied shows fallback with gallery & manual entry.
        expect(find.text('Camera permission unavailable'), findsOneWidget);
        expect(find.text('Log manually instead'), findsOneWidget);

        // 1st gallery pick: cancelled.
        await tester.tap(find.text('Choose from gallery'));
        await tester.pumpAndSettle();
        expect(find.text('Photo selection cancelled.'), findsOneWidget);

        // 2nd gallery pick: invalid file rejected cleanly.
        await tester.tap(find.text('Choose from gallery'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Could not use this file. Select a valid JPEG or PNG image up to 2 MB.',
          ),
          findsOneWidget,
        );

        // 3rd gallery pick: valid synthetic PNG opens preview with EXIF-removed badge.
        await tester.tap(find.text('Choose from gallery'));
        await tester.pumpAndSettle();
        expect(find.text('Photo Preview'), findsOneWidget);
        expect(find.textContaining('640×480 px'), findsOneWidget);
        expect(find.text('Continue to manual entry'), findsOneWidget);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );

  testWidgets(
    'Camera capture -> preview -> retake -> continue to manual entry',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      try {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWithValue(db),
              initialAppSettingsProvider.overrideWithValue(
                const AppSettings(localeCode: 'en', onboardingDone: true),
              ),
              imageProcessorProvider.overrideWithValue(_FakeImageProcessor()),
              cameraSessionFactoryProvider.overrideWithValue(
                () => _FakeCameraSession(
                  CameraReadyStatus.ready,
                  pictureBytes: _syntheticPng,
                ),
              ),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Take Meal Photo'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open camera'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Capture photo'));
        await tester.pumpAndSettle();

        expect(find.text('Photo Preview'), findsOneWidget);
        await tester.drag(find.byType(ListView).last, const Offset(0, -250));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Retake / change'));
        await tester.pumpAndSettle();
        expect(find.text('Capture photo'), findsOneWidget);

        await tester.tap(find.text('Capture photo'));
        await tester.pumpAndSettle();
        await tester.drag(find.byType(ListView).last, const Offset(0, -250));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue to manual entry'));
        await tester.pumpAndSettle();
        expect(find.text('New Meal'), findsOneWidget);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db.close();
      }
    },
  );

  testWidgets(
    'Demo flow: switch among 3 presets -> edit -> save -> persists after restart -> delete',
    (tester) async {
      final tempDir = Directory.systemTemp.createTempSync('nutrivision_demo_');
      final dbFile = File('${tempDir.path}/demo.sqlite');
      final fixedClock = _FixedClock(DateTime(2026, 12, 9, 8, 30));
      AppDatabase? db1;
      AppDatabase? db2;

      try {
        db1 = AppDatabase(NativeDatabase(dbFile));
        await DriftSettingsRepository(db1).save(
          const AppSettings(
            localeCode: 'en',
            onboardingDone: true,
            kcalGoal: 2000,
          ),
        );
        final initial1 = await DriftSettingsRepository(db1).load();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appClockProvider.overrideWithValue(fixedClock),
              appDatabaseProvider.overrideWithValue(db1),
              initialAppSettingsProvider.overrideWithValue(initial1),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        // Open Demo Mode from Dashboard banner.
        await tester.tap(find.text('DEMO MODE • OFFLINE SAMPLE'));
        await tester.pumpAndSettle();

        // Select 2nd sample meal (Oatmeal with Banana & Almonds).
        await tester.tap(find.text('Oatmeal with Banana & Almonds'));
        await tester.pumpAndSettle();

        // Scroll to Edit & save demo meal.
        final editSaveBtn = find.text('Edit & save demo meal');
        await tester.drag(find.byType(ListView).last, const Offset(0, -1000));
        await tester.pumpAndSettle();
        expect(find.text('Oats, regular and quick, dry'), findsOneWidget);
        await tester.drag(find.byType(ListView).last, const Offset(0, -600));
        await tester.pumpAndSettle();
        await tester.tap(editSaveBtn);
        await tester.pumpAndSettle();

        expect(find.text('New Meal'), findsOneWidget);

        // Save demo meal.
        final editorList = find.descendant(
          of: find.byType(MealEditorScreen),
          matching: find.byType(ListView),
        );
        await tester.dragUntilVisible(
          find.text('Save meal'),
          editorList,
          const Offset(0, -300),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Save meal'));
        await tester.pumpAndSettle();

        // Verify saved meal appears on Home Dashboard.
        expect(find.text('Oatmeal with Banana & Almonds'), findsOneWidget);

        // Simulate restart with second DB handle.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db1.close();
        db1 = null;

        db2 = AppDatabase(NativeDatabase(dbFile));
        final initial2 = await DriftSettingsRepository(db2).load();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appClockProvider.overrideWithValue(fixedClock),
              appDatabaseProvider.overrideWithValue(db2),
              initialAppSettingsProvider.overrideWithValue(initial2),
            ],
            child: const NutriVisionApp(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Diary'));
        await tester.pumpAndSettle();
        expect(find.text('Oatmeal with Banana & Almonds'), findsOneWidget);

        // Open details -> verify Demo chip -> delete with confirmation.
        await tester.tap(find.text('Oatmeal with Banana & Almonds'));
        await tester.pumpAndSettle();
        expect(find.text('Demo'), findsOneWidget);

        await tester.tap(find.byTooltip('Delete'));
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.text('Delete'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('No meals logged for this date.'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db2.close();
        db2 = null;
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
        await db1?.close();
        await db2?.close();
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      }
    },
  );
}
