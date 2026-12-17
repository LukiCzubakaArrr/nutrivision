import 'dart:typed_data';

import 'package:nutrivision/core/errors/app_failure.dart';

/// Validated, orientation-normalized, EXIF-stripped meal photo ready for preview or AI.
final class ProcessedMealImage {
  const ProcessedMealImage({
    required this.bytes,
    required this.mimeType,
    required this.width,
    required this.height,
  });

  final Uint8List bytes;
  final String mimeType;
  final int width;
  final int height;

  int get sizeBytes => bytes.lengthInBytes;
}

/// Pure Dart MIME/magic-byte validator for JPEG and PNG payloads.
abstract final class ImageMimeValidator {
  static const int defaultMaxSide = 768;
  static const int defaultTargetBytes = 500 * 1024;
  static const int defaultMaxBytes = 2 * 1024 * 1024;

  /// Detects `'image/jpeg'` or `'image/png'` from magic bytes; returns `null` if invalid.
  static String? detectMimeType(Uint8List bytes) {
    if (bytes.length < 8) {
      return null;
    }
    // JPEG: FF D8 FF
    if (bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF) {
      return 'image/jpeg';
    }
    // PNG: 89 50 4E 47 0D 0A 1A 0A
    if (bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47 &&
        bytes[4] == 0x0D &&
        bytes[5] == 0x0A &&
        bytes[6] == 0x1A &&
        bytes[7] == 0x0A) {
      return 'image/png';
    }
    return null;
  }
}

/// Exception carrying a typed [AppFailure] for media capture/processing errors.
final class MediaProcessingException implements Exception {
  const MediaProcessingException(this.failure);

  final AppFailure failure;
}

/// Abstract image normalization and EXIF-stripping contract.
abstract interface class ImageProcessor {
  Future<ProcessedMealImage> processBytes(
    Uint8List rawBytes, {
    int maxSide = ImageMimeValidator.defaultMaxSide,
    int targetBytes = ImageMimeValidator.defaultTargetBytes,
    int maxBytes = ImageMimeValidator.defaultMaxBytes,
  });
}
