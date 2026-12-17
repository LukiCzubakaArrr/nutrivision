import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Cleans temporary files created by camera/gallery/image compression during full local reset.
abstract interface class TempFileCleaner {
  Future<void> clearTemporaryFiles();
}

final class SystemTempFileCleaner implements TempFileCleaner {
  const SystemTempFileCleaner();

  @override
  Future<void> clearTemporaryFiles() async {
    try {
      final tempDir = await getTemporaryDirectory();
      if (!await tempDir.exists()) {
        return;
      }
      await for (final entity in tempDir.list(followLinks: false)) {
        try {
          if (entity is File) {
            await entity.delete();
          } else if (entity is Directory) {
            await entity.delete(recursive: true);
          }
        } catch (_) {
          // Ignore locked OS temp files outside app control.
        }
      }
    } catch (_) {
      // Ignore on environments where path_provider temp directory is unavailable.
    }
  }
}
