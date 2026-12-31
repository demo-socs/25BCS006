import 'package:image_picker/image_picker.dart';

/// Result of picking and validating a plant image from device storage.
class ImageUploadResult {
  const ImageUploadResult._({
    this.image,
    this.fileSizeBytes,
    this.errorMessage,
    this.wasCancelled = false,
  });

  const ImageUploadResult.success({
    required XFile image,
    required int fileSizeBytes,
  }) : this._(image: image, fileSizeBytes: fileSizeBytes);

  const ImageUploadResult.failure(String message) : this._(errorMessage: message);

  const ImageUploadResult.cancelled() : this._(wasCancelled: true);

  final XFile? image;
  final int? fileSizeBytes;
  final String? errorMessage;
  final bool wasCancelled;

  bool get isSuccess => image != null && errorMessage == null;
}

/// Handles picking plant images from device storage with format and size validation.
class ImageUploadService {
  ImageUploadService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Allowed image file extensions.
  static const Set<String> allowedExtensions = {'jpg', 'jpeg', 'png', 'webp'};

  /// Maximum allowed file size: 5 MB.
  static const int maxFileSizeBytes = 5 * 1024 * 1024;

  /// Validates format and file size for a picked [XFile].
  Future<ImageUploadResult> validateFile(XFile file) async {
    final name = file.name.trim().toLowerCase();
    final dotIndex = name.lastIndexOf('.');
    final extension = dotIndex >= 0 ? name.substring(dotIndex + 1) : '';

    if (extension.isEmpty || !allowedExtensions.contains(extension)) {
      return const ImageUploadResult.failure(
        'Unsupported format. Please select a JPG, JPEG, PNG, or WEBP image.',
      );
    }

    final sizeBytes = await file.length();
    if (sizeBytes <= 0) {
      return const ImageUploadResult.failure('The selected file appears to be empty.');
    }
    if (sizeBytes > maxFileSizeBytes) {
      return const ImageUploadResult.failure(
        'Image is too large. Please choose a file smaller than 5 MB.',
      );
    }

    return ImageUploadResult.success(image: file, fileSizeBytes: sizeBytes);
  }

  /// Opens device gallery/storage and returns a validated [ImageUploadResult].
  Future<ImageUploadResult> pickFromGallery() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) {
        return const ImageUploadResult.cancelled();
      }
      return await validateFile(picked);
    } catch (_) {
      return const ImageUploadResult.failure(
        'Could not open device storage. Please check permissions and try again.',
      );
    }
  }
}
