import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plantsafepet/services/image_upload_service.dart';

void main() {
  final service = ImageUploadService();

  group('ImageUploadService.validateFile', () {
    test('accepts valid jpg image within size limit', () async {
      final file = XFile.fromData(Uint8List(1024), name: 'leaf.jpg');
      final result = await service.validateFile(file);
      expect(result.isSuccess, isTrue);
      expect(result.fileSizeBytes, 1024);
    });

    test('rejects unsupported file extension', () async {
      final file = XFile.fromData(Uint8List(512), name: 'notes.pdf');
      final result = await service.validateFile(file);
      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('Unsupported format'));
    });

    test('rejects empty image file', () async {
      final file = XFile.fromData(Uint8List(0), name: 'empty.png');
      final result = await service.validateFile(file);
      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('empty'));
    });

    test('rejects file larger than 5 MB', () async {
      final file = XFile.fromData(
        Uint8List(ImageUploadService.maxFileSizeBytes + 1),
        name: 'huge.webp',
      );
      final result = await service.validateFile(file);
      expect(result.isSuccess, isFalse);
      expect(result.errorMessage, contains('too large'));
    });
  });
}
