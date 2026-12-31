import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plantsafepet/services/plant_identification_service.dart';

void main() {
  final sampleImage = XFile.fromData(Uint8List(128), name: 'sample.jpg');

  group('PlantIdentificationService', () {
    test('returns explicit failure when API key is missing', () async {
      final service = PlantIdentificationService(apiKey: '');
      final result = await service.identify(sampleImage);
      expect(result.isSuccess, isFalse);
      expect(result.matches, isEmpty);
      expect(result.errorMessage, contains('API key is not configured'));
    });

    test('handles 401 unauthorized response without fake results', () async {
      final client = MockClient((_) async => http.Response('Unauthorized', 401));
      final service = PlantIdentificationService(apiKey: 'bad-key', client: client);
      final result = await service.identify(sampleImage);
      expect(result.isSuccess, isFalse);
      expect(result.matches, isEmpty);
      expect(result.errorMessage, contains('Invalid or unauthorized'));
    });

    test('handles 404 no match response without fake results', () async {
      final client = MockClient((_) async => http.Response('Not Found', 404));
      final service = PlantIdentificationService(apiKey: 'valid-key', client: client);
      final result = await service.identify(sampleImage);
      expect(result.isSuccess, isFalse);
      expect(result.matches, isEmpty);
    });

    test('parses valid Pl@ntNet response accurately', () async {
      final payload = jsonEncode({
        'results': [
          {
            'score': 0.87,
            'species': {
              'scientificNameWithoutAuthor': 'Chlorophytum comosum',
              'commonNames': ['Spider plant'],
            },
          },
        ],
      });
      final client = MockClient((_) async => http.Response(payload, 200));
      final service = PlantIdentificationService(apiKey: 'valid-key', client: client);
      final result = await service.identify(sampleImage);
      expect(result.isSuccess, isTrue);
      expect(result.matches.length, 1);
      expect(result.matches.first.scientificName, 'Chlorophytum comosum');
      expect(result.matches.first.commonNames.first, 'Spider plant');
      expect(result.matches.first.score, closeTo(0.87, 0.001));
    });
  });
}
