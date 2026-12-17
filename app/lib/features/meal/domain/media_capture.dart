import 'dart:typed_data';

/// Abstract gallery picker so widget tests can simulate selection, cancellation, and invalid files.
abstract interface class GalleryPickerService {
  /// Returns raw selected image bytes, or `null` when the user cancels picking.
  Future<Uint8List?> pickImageBytes();
}

/// Result of checking camera permission and hardware availability.
enum CameraReadyStatus { ready, permissionDenied, unavailable }

/// Abstract camera session handle used by [CaptureScreen] so UI stays testable without hardware.
abstract interface class CameraSession {
  Future<CameraReadyStatus> initialize();
  Future<Uint8List?> takePictureBytes();
  Future<void> dispose();
}
