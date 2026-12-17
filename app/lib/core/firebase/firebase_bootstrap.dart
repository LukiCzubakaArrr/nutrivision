import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Availability status of optional Firebase initialization.
enum FirebaseBootstrapStatus { initialized, unconfigured }

/// Initializes Firebase, App Check, and Remote Config only when platform
/// configuration exists; never blocks cold start or offline/demo flows.
abstract final class FirebaseBootstrap {
  static Future<FirebaseBootstrapStatus> initializeSafely() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }
      await FirebaseAppCheck.instance.activate(
        providerAndroid: kDebugMode
            ? const AndroidDebugProvider()
            : const AndroidPlayIntegrityProvider(),
        providerApple: kDebugMode
            ? const AppleDebugProvider()
            : const AppleAppAttestWithDeviceCheckFallbackProvider(),
      );
      return FirebaseBootstrapStatus.initialized;
    } catch (_) {
      // Missing google-services.json / GoogleService-Info.plist / unsupported platform:
      // fall back cleanly to offline & demo mode without exposing raw errors.
      return FirebaseBootstrapStatus.unconfigured;
    }
  }
}
