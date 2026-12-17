import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';

/// Native-backed image processor using `flutter_image_compress` to normalize
/// orientation, strip EXIF metadata, resize to [maxSide], and verify decoding.
final class FlutterImageProcessor implements ImageProcessor {
  const FlutterImageProcessor();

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
        AppFailure(type: AppFailureType.invalidInput, code: 'unsupported_mime'),
      );
    }

    // Verify the source bytes decode cleanly before compressing.
    await _decodeDimensions(rawBytes);

    final format = mime == 'image/png'
        ? CompressFormat.png
        : CompressFormat.jpeg;
    Uint8List compressed = rawBytes;
    const qualities = [85, 70, 55];

    for (final quality in qualities) {
      final attempt = await FlutterImageCompress.compressWithList(
        rawBytes,
        minWidth: maxSide,
        minHeight: maxSide,
        quality: quality,
        format: format,
        autoCorrectionAngle: true,
        keepExif: false,
      );
      compressed = attempt;
      if (compressed.lengthInBytes <= targetBytes) {
        break;
      }
    }

    // If PNG remains above targetBytes, transcode to JPEG without EXIF to stay under limit.
    if (compressed.lengthInBytes > maxBytes && format == CompressFormat.png) {
      for (final quality in qualities) {
        final attempt = await FlutterImageCompress.compressWithList(
          rawBytes,
          minWidth: maxSide,
          minHeight: maxSide,
          quality: quality,
          format: CompressFormat.jpeg,
          autoCorrectionAngle: true,
          keepExif: false,
        );
        compressed = attempt;
        if (compressed.lengthInBytes <= targetBytes) {
          break;
        }
      }
    }

    if (compressed.lengthInBytes > maxBytes) {
      throw const MediaProcessingException(
        AppFailure(type: AppFailureType.invalidInput, code: 'image_too_large'),
      );
    }

    final outputMime =
        ImageMimeValidator.detectMimeType(compressed) ?? 'image/jpeg';
    final dimensions = await _decodeDimensions(compressed);
    return ProcessedMealImage(
      bytes: compressed,
      mimeType: outputMime,
      width: dimensions.$1,
      height: dimensions.$2,
    );
  }

  Future<(int, int)> _decodeDimensions(Uint8List bytes) async {
    ui.Codec? codec;
    ui.FrameInfo? frame;
    try {
      codec = await ui.instantiateImageCodec(bytes);
      frame = await codec.getNextFrame();
      final width = frame.image.width;
      final height = frame.image.height;
      if (width <= 0 || height <= 0) {
        throw const MediaProcessingException(
          AppFailure(type: AppFailureType.invalidInput, code: 'empty_image'),
        );
      }
      return (width, height);
    } catch (e) {
      if (e is MediaProcessingException) {
        rethrow;
      }
      throw const MediaProcessingException(
        AppFailure(type: AppFailureType.invalidInput, code: 'corrupt_image'),
      );
    } finally {
      frame?.image.dispose();
      codec?.dispose();
    }
  }
}
