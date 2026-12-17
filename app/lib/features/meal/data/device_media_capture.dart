import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/features/meal/domain/media_capture.dart';

/// Production gallery picker backed by `image_picker` (system photo picker).
final class ImagePickerGalleryService implements GalleryPickerService {
  ImagePickerGalleryService({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<Uint8List?> pickImageBytes() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) {
      return null;
    }
    return file.readAsBytes();
  }
}

/// Production camera session backed by `camera` plugin.
final class DeviceCameraSession implements CameraSession {
  CameraController? _controller;

  CameraController? get controller => _controller;

  @override
  Future<CameraReadyStatus> initialize() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        return CameraReadyStatus.unavailable;
      }
      final back = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      final ctrl = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await ctrl.initialize();
      _controller = ctrl;
      return CameraReadyStatus.ready;
    } on CameraException catch (e) {
      if (e.code == 'CameraAccessDenied' ||
          e.code == 'CameraAccessDeniedWithoutPrompt' ||
          e.code == 'CameraAccessRestricted') {
        return CameraReadyStatus.permissionDenied;
      }
      return CameraReadyStatus.unavailable;
    } on MissingPluginException {
      return CameraReadyStatus.unavailable;
    }
  }

  @override
  Future<Uint8List?> takePictureBytes() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isInitialized) {
      return null;
    }
    final file = await ctrl.takePicture();
    return file.readAsBytes();
  }

  @override
  Future<void> dispose() async {
    await _controller?.dispose();
    _controller = null;
  }
}

/// Helper widget rendering [CameraPreview] when [session] is a [DeviceCameraSession].
class CameraPreviewSurface extends StatelessWidget {
  const CameraPreviewSurface({required this.session, super.key});

  final CameraSession session;

  @override
  Widget build(BuildContext context) {
    final deviceSession = session;
    if (deviceSession is DeviceCameraSession &&
        deviceSession.controller != null &&
        deviceSession.controller!.value.isInitialized) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: CameraPreview(deviceSession.controller!),
      );
    }
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(child: Icon(Icons.photo_camera_outlined, size: 64)),
    );
  }
}
