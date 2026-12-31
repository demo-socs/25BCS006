import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';

import '../services/image_upload_service.dart';
import '../services/plant_identification_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';

enum _CameraState { initializing, permissionDenied, permanentlyDenied, unavailable, ready, captured }

class ScanPlantScreen extends StatefulWidget {
  const ScanPlantScreen({super.key, this.onOpenSearch});

  final VoidCallback? onOpenSearch;

  @override
  State<ScanPlantScreen> createState() => _ScanPlantScreenState();
}

class _ScanPlantScreenState extends State<ScanPlantScreen> {
  CameraController? _controller;
  final ImageUploadService _uploadService = ImageUploadService();
  final PlantIdentificationService _idService = PlantIdentificationService();
  XFile? _capturedImage;
  int? _capturedFileSizeBytes;
  _CameraState _state = _CameraState.initializing;
  String? _statusMessage;
  bool _isCapturing = false;
  bool _isUploading = false;
  bool _isIdentifying = false;
  List<PlantMatch>? _matches;
  String? _identificationError;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _initCamera() async {
    setState(() {
      _state = _CameraState.initializing;
      _statusMessage = null;
    });

    if (!kIsWeb) {
      final permission = await Permission.camera.request();
      if (!mounted) return;
      if (permission.isPermanentlyDenied) {
        setState(() {
          _state = _CameraState.permanentlyDenied;
          _statusMessage = 'Camera permission is permanently denied. Enable it in app settings to scan plants.';
        });
        return;
      }
      if (!permission.isGranted) {
        setState(() {
          _state = _CameraState.permissionDenied;
          _statusMessage = 'Camera permission is required to preview and capture plant photos.';
        });
        return;
      }
    }

    try {
      final cameras = await availableCameras();
      if (!mounted) return;
      if (cameras.isEmpty) {
        setState(() {
          _state = _CameraState.unavailable;
          _statusMessage = 'No camera was found on this device.';
        });
        return;
      }

      final backCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      final previous = _controller;
      final controller = CameraController(backCamera, ResolutionPreset.medium, enableAudio: false);
      _controller = controller;
      await previous?.dispose();
      await controller.initialize();
      if (!mounted) return;

      setState(() {
        _capturedImage = null;
        _state = _CameraState.ready;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _state = _CameraState.unavailable;
        _statusMessage = 'Could not start the camera. You can search by plant name instead.';
      });
    }
  }

  Future<void> _capturePhoto() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized || _isCapturing) return;

    setState(() => _isCapturing = true);
    try {
      final photo = await controller.takePicture();
      if (!mounted) return;
      setState(() {
        _capturedImage = photo;
        _state = _CameraState.captured;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to capture photo. Please try again.')),
      );
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  void _retakePhoto() {
    setState(() {
      _capturedImage = null;
      _capturedFileSizeBytes = null;
      _matches = null;
      _identificationError = null;
      _state = _controller != null && _controller!.value.isInitialized
          ? _CameraState.ready
          : _CameraState.initializing;
    });
    if (_state == _CameraState.initializing) {
      _initCamera();
    }
  }

  Future<void> _identifyCapturedPlant() async {
    final image = _capturedImage;
    if (image == null || _isIdentifying) return;

    setState(() {
      _isIdentifying = true;
      _matches = null;
      _identificationError = null;
    });

    final result = await _idService.identify(image);
    if (!mounted) return;
    setState(() {
      _isIdentifying = false;
      if (result.isSuccess) {
        _matches = result.matches;
      } else {
        _identificationError = result.errorMessage ?? 'Identification failed.';
      }
    });
  }

  Future<void> _uploadFromStorage() async {
    if (_isUploading) return;
    setState(() => _isUploading = true);

    final result = await _uploadService.pickFromGallery();
    if (!mounted) return;
    setState(() => _isUploading = false);

    if (result.wasCancelled) return;
    if (!result.isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.errorMessage ?? 'Invalid image selected.')),
      );
      return;
    }

    setState(() {
      _capturedImage = result.image;
      _capturedFileSizeBytes = result.fileSizeBytes;
      _state = _CameraState.captured;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Plant')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            _buildPreviewArea(context),
            const SizedBox(height: AppTokens.spaceLg),
            _buildControls(),
            if (_identificationError != null) ...[
              const SizedBox(height: AppTokens.spaceMd),
              AppCard(
                backgroundColor: AppColors.toxicBg,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.error_outline_rounded, color: AppColors.toxic, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Scan Failed',
                          style: TextStyle(color: AppColors.toxic, fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppTokens.spaceXs),
                    Text(
                      _identificationError!,
                      style: const TextStyle(color: AppColors.toxic),
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    AppSecondaryButton(
                      label: 'Retry Identification',
                      icon: Icons.refresh_rounded,
                      onPressed: _isIdentifying ? null : _identifyCapturedPlant,
                    ),
                  ],
                ),
              ),
            ],
            if (_matches != null && _matches!.isNotEmpty) ...[
              const SizedBox(height: AppTokens.spaceMd),
              if (_matches!.first.score < 0.40) ...[
                AppCard(
                  backgroundColor: AppColors.cautionBg,
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded, color: AppColors.caution, size: 22),
                      SizedBox(width: AppTokens.spaceSm),
                      Expanded(
                        child: Text(
                          'Uncertain match (below 40% confidence). Try retaking the photo in better light and do not assume the plant is pet-safe.',
                          style: TextStyle(color: AppColors.caution, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppTokens.spaceSm),
              ],
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Identification Results',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    ..._matches!.map((match) {
                      final percent = (match.score * 100).clamp(0, 100);
                      final displayName = match.commonNames.isNotEmpty
                          ? match.commonNames.first
                          : match.scientificName;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    displayName,
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                Text(
                                  '${percent.toStringAsFixed(1)}%',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: percent >= 40 ? AppColors.safe : AppColors.caution,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              match.scientificName,
                              style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontSize: 13,
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: match.score.clamp(0.0, 1.0),
                              minHeight: 6,
                              borderRadius: BorderRadius.circular(999),
                              color: percent >= 40 ? AppColors.safe : AppColors.caution,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
            if (_capturedFileSizeBytes != null && _state == _CameraState.captured) ...[
              const SizedBox(height: AppTokens.spaceXs),
              Text(
                'Selected file size: ${(_capturedFileSizeBytes! / 1024).toStringAsFixed(1)} KB',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
            const SizedBox(height: AppTokens.spaceSm),
            AppSecondaryButton(
              label: _isUploading ? 'Opening Gallery...' : 'Upload from Device Storage',
              icon: Icons.photo_library_outlined,
              expand: true,
              onPressed: _isUploading ? null : _uploadFromStorage,
            ),
            if (widget.onOpenSearch != null) ...[
              const SizedBox(height: AppTokens.spaceSm),
              AppSecondaryButton(
                label: 'Search Plant by Name Instead',
                icon: Icons.search_rounded,
                expand: true,
                onPressed: widget.onOpenSearch,
              ),
            ],
            const SizedBox(height: AppTokens.spaceLg),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tips for a better scan', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: AppTokens.spaceSm),
                  Text('• Use natural daylight and avoid harsh shadows.'),
                  SizedBox(height: 4),
                  Text('• Keep one clear leaf or bloom in focus.'),
                  SizedBox(height: 4),
                  Text('• Double-check critical cases with your veterinarian.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewArea(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final boxDecoration = BoxDecoration(
      color: colors.primary.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(AppTokens.radiusXl),
      border: Border.all(color: colors.primary.withValues(alpha: 0.35), width: 2),
    );

    if (_state == _CameraState.captured && _capturedImage != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
        child: SizedBox(
          height: 300,
          width: double.infinity,
          child: kIsWeb
              ? Image.network(_capturedImage!.path, fit: BoxFit.cover)
              : Image.file(File(_capturedImage!.path), fit: BoxFit.cover),
        ),
      );
    }

    if (_state == _CameraState.ready && _controller != null && _controller!.value.isInitialized) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
        child: SizedBox(
          height: 300,
          width: double.infinity,
          child: CameraPreview(_controller!),
        ),
      );
    }

    return Container(
      height: 300,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      decoration: boxDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_state == _CameraState.initializing)
            const CircularProgressIndicator()
          else
            Icon(
              _state == _CameraState.unavailable
                  ? Icons.videocam_off_outlined
                  : Icons.no_photography_outlined,
              size: 56,
              color: colors.primary,
            ),
          const SizedBox(height: AppTokens.spaceMd),
          Text(
            _state == _CameraState.initializing
                ? 'Starting camera...'
                : _statusMessage ?? 'Camera unavailable',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return switch (_state) {
      _CameraState.ready => AppPrimaryButton(
          label: 'Capture Plant Photo',
          icon: Icons.camera_alt_rounded,
          isLoading: _isCapturing,
          expand: true,
          onPressed: _capturePhoto,
        ),
      _CameraState.captured => Column(
          children: [
            AppPrimaryButton(
              label: 'Identify Plant',
              icon: Icons.biotech_rounded,
              isLoading: _isIdentifying,
              expand: true,
              onPressed: _isIdentifying ? null : _identifyCapturedPlant,
            ),
            const SizedBox(height: AppTokens.spaceSm),
            AppSecondaryButton(
              label: 'Retake Photo',
              icon: Icons.refresh_rounded,
              expand: true,
              onPressed: _retakePhoto,
            ),
          ],
        ),
      _CameraState.permissionDenied => AppPrimaryButton(
          label: 'Allow Camera Permission',
          icon: Icons.lock_open_rounded,
          expand: true,
          onPressed: _initCamera,
        ),
      _CameraState.permanentlyDenied => AppPrimaryButton(
          label: 'Open App Settings',
          icon: Icons.settings_rounded,
          expand: true,
          onPressed: openAppSettings,
        ),
      _CameraState.unavailable => AppPrimaryButton(
          label: 'Retry Camera',
          icon: Icons.refresh_rounded,
          expand: true,
          onPressed: _initCamera,
        ),
      _CameraState.initializing => const AppPrimaryButton(
          label: 'Initializing...',
          isLoading: true,
          expand: true,
          onPressed: null,
        ),
    };
  }
}
