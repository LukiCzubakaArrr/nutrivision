import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:nutrivision/core/telemetry/log_sanitizer.dart';

/// Optional crash reporting contract disabled by default until user opt-in.
abstract interface class CrashReporter {
  bool get isCollectionEnabled;

  Future<void> setCollectionEnabled(bool enabled);

  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String reason = 'unhandled_error',
    bool fatal = false,
  });

  void installGlobalHandlers();
}

/// Sanitized Firebase Crashlytics adapter (`docs/SECURITY.md`):
/// stays inactive unless Firebase is configured AND explicit user consent is granted.
final class FirebaseCrashReporter implements CrashReporter {
  FirebaseCrashReporter({required this.firebaseReady});

  final bool firebaseReady;
  bool _enabled = false;
  bool _handlersInstalled = false;

  @override
  bool get isCollectionEnabled => firebaseReady && _enabled;

  @override
  Future<void> setCollectionEnabled(bool enabled) async {
    _enabled = enabled;
    if (!firebaseReady) {
      return;
    }
    try {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
        enabled,
      );
    } catch (_) {
      // Never block app lifecycle if native Crashlytics is unavailable.
    }
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String reason = 'unhandled_error',
    bool fatal = false,
  }) async {
    if (!isCollectionEnabled) {
      return;
    }
    try {
      await FirebaseCrashlytics.instance.recordError(
        LogSanitizer.summarizeError(error),
        stack,
        reason: LogSanitizer.sanitizeMessage(reason),
        fatal: fatal,
      );
    } catch (_) {
      // Never propagate crash reporter failures into application flows.
    }
  }

  @override
  void installGlobalHandlers() {
    if (_handlersInstalled || !firebaseReady) {
      return;
    }
    _handlersInstalled = true;

    final previousFlutterError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      previousFlutterError?.call(details);
      if (isCollectionEnabled) {
        unawaited(
          recordError(
            details.exception,
            details.stack ?? StackTrace.current,
            reason: 'flutter_framework_error',
            fatal: true,
          ),
        );
      }
    };

    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      if (isCollectionEnabled) {
        unawaited(
          recordError(
            error,
            stack,
            reason: 'platform_dispatcher_error',
            fatal: true,
          ),
        );
      }
      // In debug mode allow standard error reporting; avoid swallowing in release only when needed.
      return !kDebugMode && isCollectionEnabled;
    };
  }
}

/// Safe no-op crash reporter for tests or offline/unconfigured environments.
final class NoopCrashReporter implements CrashReporter {
  bool _enabled = false;

  @override
  bool get isCollectionEnabled => _enabled;

  @override
  Future<void> setCollectionEnabled(bool enabled) async {
    _enabled = enabled;
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stack, {
    String reason = 'unhandled_error',
    bool fatal = false,
  }) async {}

  @override
  void installGlobalHandlers() {}
}
