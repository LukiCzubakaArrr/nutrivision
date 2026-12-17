import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nutrivision/app/providers/app_preferences_provider.dart';
import 'package:nutrivision/app/providers/database_providers.dart';
import 'package:nutrivision/app/router/app_routes.dart';
import 'package:nutrivision/core/errors/app_failure.dart';
import 'package:nutrivision/core/localization/l10n_extension.dart';
import 'package:nutrivision/core/nutrition/local_day.dart';
import 'package:nutrivision/features/meal/data/device_media_capture.dart';
import 'package:nutrivision/features/meal/domain/ai_analysis_coordinator.dart';
import 'package:nutrivision/features/meal/domain/ai_meal_contract.dart';
import 'package:nutrivision/features/meal/domain/image_processor.dart';
import 'package:nutrivision/features/meal/domain/media_capture.dart';

/// Input mode for [CaptureScreen].
enum CaptureMode { camera, gallery }

/// Handles in-context camera capture (F03), gallery picking (F04), local normalization,
/// EXIF stripping, preview, AI consent + analysis (F05), and offline manual fallback.
class CaptureScreen extends ConsumerStatefulWidget {
  const CaptureScreen({required this.initialMode, super.key});

  final CaptureMode initialMode;

  @override
  ConsumerState<CaptureScreen> createState() => _CaptureScreenState();
}

enum _CaptureStep {
  cameraContextPrompt,
  cameraLive,
  cameraDenied,
  cameraUnavailable,
  pickingGallery,
  processing,
  preview,
}

class _CaptureScreenState extends ConsumerState<CaptureScreen> {
  CameraSession? _cameraSession;
  _CaptureStep _step = _CaptureStep.cameraContextPrompt;
  ProcessedMealImage? _previewImage;
  String? _errorMessage;
  bool _busy = false;
  bool _analyzing = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialMode == CaptureMode.gallery) {
      _step = _CaptureStep.pickingGallery;
      Future.microtask(_pickFromGallery);
    } else {
      _step = _CaptureStep.cameraContextPrompt;
    }
  }

  @override
  void dispose() {
    _disposeCamera();
    super.dispose();
  }

  Future<void> _disposeCamera() async {
    final session = _cameraSession;
    _cameraSession = null;
    await session?.dispose();
  }

  Future<void> _startCamera() async {
    if (_busy) {
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    await _disposeCamera();
    final session = ref.read(cameraSessionFactoryProvider)();
    _cameraSession = session;
    final status = await session.initialize();
    if (!mounted) {
      await session.dispose();
      return;
    }
    setState(() {
      _busy = false;
      _step = switch (status) {
        CameraReadyStatus.ready => _CaptureStep.cameraLive,
        CameraReadyStatus.permissionDenied => _CaptureStep.cameraDenied,
        CameraReadyStatus.unavailable => _CaptureStep.cameraUnavailable,
      };
    });
  }

  Future<void> _capturePhoto() async {
    final session = _cameraSession;
    if (session == null || _busy) {
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final raw = await session.takePictureBytes();
      if (!mounted) {
        return;
      }
      if (raw == null) {
        setState(() {
          _busy = false;
          _errorMessage = context.l10n.captureCancelledMessage;
        });
        return;
      }
      await _processAndPreview(raw);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _errorMessage = context.l10n.captureInvalidImageError;
        });
      }
    }
  }

  Future<void> _pickFromGallery() async {
    if (_busy) {
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
      _step = _CaptureStep.pickingGallery;
    });
    try {
      final raw = await ref.read(galleryPickerServiceProvider).pickImageBytes();
      if (!mounted) {
        return;
      }
      if (raw == null) {
        setState(() {
          _busy = false;
          _errorMessage = context.l10n.captureCancelledMessage;
          _step = _CaptureStep.cameraContextPrompt;
        });
        return;
      }
      await _processAndPreview(raw);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _errorMessage = context.l10n.captureInvalidImageError;
          _step = _CaptureStep.cameraContextPrompt;
        });
      }
    }
  }

  Future<void> _processAndPreview(Uint8List rawBytes) async {
    setState(() => _step = _CaptureStep.processing);
    final maxSide = ref
        .read(remoteConfigServiceProvider)
        .currentConfig
        .imageMaxSide;
    try {
      final processed = await ref
          .read(imageProcessorProvider)
          .processBytes(rawBytes, maxSide: maxSide);
      if (!mounted) {
        return;
      }
      await _disposeCamera();
      setState(() {
        _previewImage = processed;
        _step = _CaptureStep.preview;
        _busy = false;
        _errorMessage = null;
      });
    } on MediaProcessingException {
      if (mounted) {
        setState(() {
          _previewImage = null;
          _busy = false;
          _errorMessage = context.l10n.captureInvalidImageError;
          _step = _CaptureStep.cameraContextPrompt;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _previewImage = null;
          _busy = false;
          _errorMessage = context.l10n.captureInvalidImageError;
          _step = _CaptureStep.cameraContextPrompt;
        });
      }
    }
  }

  Future<void> _analyzeWithAi() async {
    final image = _previewImage;
    if (image == null || _analyzing) {
      return;
    }
    final prefsNotifier = ref.read(appPreferencesProvider.notifier);
    var consentGranted = ref
        .read(appPreferencesProvider)
        .settings
        .aiConsentGranted;

    if (!consentGranted) {
      final accepted = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(context.l10n.aiConsentTitle),
          content: SingleChildScrollView(
            child: Text(context.l10n.aiConsentBody),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(context.l10n.aiConsentDecline),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(context.l10n.aiConsentAccept),
            ),
          ],
        ),
      );
      if (accepted != true || !mounted) {
        return;
      }
      await prefsNotifier.setAiConsentGranted(true);
      if (!mounted) {
        return;
      }
      consentGranted = true;
    }

    setState(() {
      _analyzing = true;
      _errorMessage = null;
    });

    try {
      final langCode = Localizations.localeOf(context).languageCode;
      final outcome = await ref
          .read(aiAnalysisCoordinatorProvider)
          .analyze(
            image: image,
            consentGranted: consentGranted,
            attemptsUsedOnDay: (day) =>
                ref.read(appPreferencesProvider).settings.attemptsUsedOn(day),
            onAttemptStarted: (day) => prefsNotifier.recordAiAttempt(day),
            languageCode: langCode,
          );

      if (!mounted) {
        return;
      }
      switch (outcome) {
        case AiAnalysisNoFood():
          setState(() {
            _analyzing = false;
            _errorMessage = context.l10n.aiErrorNoFood;
          });
        case AiAnalysisSuccess(:final draft):
          setState(() {
            _analyzing = false;
            _previewImage = null;
            _step = _CaptureStep.cameraContextPrompt;
          });
          final saved = await context.push<bool>(
            AppRoutes.review,
            extra: draft,
          );
          if (saved == true && mounted) {
            context.pop(true);
          }
      }
    } on AiAnalysisException catch (e) {
      if (mounted) {
        setState(() {
          _analyzing = false;
          _errorMessage = _mapFailureMessage(context, e.failure.type);
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _analyzing = false;
          _errorMessage = context.l10n.aiErrorUnknown;
        });
      }
    }
  }

  String _mapFailureMessage(BuildContext context, AppFailureType type) {
    final l10n = context.l10n;
    return switch (type) {
      AppFailureType.offline => l10n.aiErrorOffline,
      AppFailureType.quota => l10n.aiErrorQuota,
      AppFailureType.timeout => l10n.aiErrorTimeout,
      AppFailureType.noFood => l10n.aiErrorNoFood,
      AppFailureType.invalidResponse => l10n.aiErrorInvalidResponse,
      AppFailureType.unavailable => l10n.aiErrorUnavailable,
      AppFailureType.blocked => l10n.aiErrorBlocked,
      AppFailureType.invalidInput => l10n.aiErrorInvalidInput,
      AppFailureType.unknown => l10n.aiErrorUnknown,
    };
  }

  void _cancelAndClear() {
    _previewImage = null;
    context.pop();
  }

  Future<void> _retake() async {
    if (_analyzing) {
      return;
    }
    setState(() {
      _previewImage = null;
      _errorMessage = null;
      _step = _CaptureStep.processing;
    });
    if (widget.initialMode == CaptureMode.gallery) {
      await _pickFromGallery();
    } else {
      await _startCamera();
    }
  }

  Future<void> _continueManual() async {
    if (_analyzing) {
      return;
    }
    setState(() {
      _previewImage = null;
      _step = _CaptureStep.cameraContextPrompt;
    });
    final saved = await context.push<bool>(AppRoutes.review);
    if (saved == true && mounted) {
      context.pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _step == _CaptureStep.preview ? l10n.previewTitle : l10n.captureTitle,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: switch (_step) {
            _CaptureStep.cameraContextPrompt => _buildCameraContextPrompt(
              context,
            ),
            _CaptureStep.cameraLive => _buildLiveCamera(context),
            _CaptureStep.cameraDenied => _buildFallbackCard(
              context,
              icon: Icons.no_photography_outlined,
              title: l10n.capturePermissionDeniedTitle,
              body: l10n.capturePermissionDeniedBody,
            ),
            _CaptureStep.cameraUnavailable => _buildFallbackCard(
              context,
              icon: Icons.videocam_off_outlined,
              title: l10n.captureUnavailableTitle,
              body: l10n.captureUnavailableBody,
            ),
            _CaptureStep.pickingGallery || _CaptureStep.processing =>
              const Center(child: CircularProgressIndicator()),
            _CaptureStep.preview => _buildPreview(context),
          },
        ),
      ),
    );
  }

  Widget _buildCameraContextPrompt(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return ListView(
      children: [
        if (_errorMessage != null) ...[
          _ErrorBanner(message: _errorMessage!),
          const SizedBox(height: 12),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.photo_camera_outlined,
                  size: 48,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.capturePermissionContextTitle,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.capturePermissionContextBody,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _busy ? null : _startCamera,
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: Text(l10n.captureGrantCameraCta),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _pickFromGallery,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l10n.captureOpenGalleryCta),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _continueManual,
                  child: Text(l10n.captureManualFallbackCta),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLiveCamera(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_errorMessage != null) ...[
          _ErrorBanner(message: _errorMessage!),
          const SizedBox(height: 12),
        ],
        Expanded(child: CameraPreviewSurface(session: _cameraSession!)),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _busy ? null : _capturePhoto,
          icon: const Icon(Icons.camera),
          label: Text(l10n.captureShutterCta),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _busy ? null : _pickFromGallery,
                icon: const Icon(Icons.photo_library_outlined),
                label: Text(l10n.captureOpenGalleryCta),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextButton(
                onPressed: _cancelAndClear,
                child: Text(l10n.mealCancel),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFallbackCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String body,
  }) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(icon, size: 48, color: theme.colorScheme.secondary),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _busy ? null : _pickFromGallery,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l10n.captureOpenGalleryCta),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _continueManual,
                  child: Text(l10n.captureManualFallbackCta),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPreview(BuildContext context) {
    final image = _previewImage;
    if (image == null) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(remoteConfigServiceProvider).currentConfig;
    final prefs = ref.watch(appPreferencesProvider);
    final today = LocalDay.fromDateTime(ref.read(appClockProvider).now());
    final used = prefs.settings.attemptsUsedOn(today);
    final remaining = (config.dailyLocalLimit - used).clamp(
      0,
      config.dailyLocalLimit,
    );

    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final kbText = NumberFormat.decimalPatternDigits(
      locale: localeTag,
      decimalDigits: 1,
    ).format(image.sizeBytes / 1024.0);

    return ListView(
      children: [
        if (_errorMessage != null) ...[
          _ErrorBanner(message: _errorMessage!),
          const SizedBox(height: 12),
        ],
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 260),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.memory(image.bytes, fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 12),
        Chip(
          avatar: const Icon(Icons.verified_user_outlined, size: 18),
          label: Text(l10n.previewSpecs(image.width, image.height, kbText)),
        ),
        const SizedBox(height: 12),
        if (config.isLiveReady) ...[
          Text(
            l10n.aiRemainingAttempts(remaining, config.dailyLocalLimit),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _analyzing ? null : _analyzeWithAi,
            icon: _analyzing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome),
            label: Text(
              _analyzing ? l10n.aiAnalyzingProgress : l10n.aiAnalyzeCta,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _analyzing ? null : _continueManual,
            icon: const Icon(Icons.edit_note),
            label: Text(l10n.previewContinueManualCta),
          ),
        ] else ...[
          Card(
            color: theme.colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.previewOfflineAiNotice,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _continueManual,
            icon: const Icon(Icons.edit_note),
            label: Text(l10n.previewContinueManualCta),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _analyzing ? null : _retake,
                child: Text(l10n.previewRetakeCta),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextButton(
                onPressed: _analyzing ? null : _cancelAndClear,
                child: Text(l10n.mealCancel),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: theme.colorScheme.onErrorContainer,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
