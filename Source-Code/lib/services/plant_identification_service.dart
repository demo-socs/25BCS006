import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

/// A single genuine species prediction returned by the Pl@ntNet API.
class PlantMatch {
  const PlantMatch({
    required this.scientificName,
    required this.commonNames,
    required this.score,
  });

  final String scientificName;
  final List<String> commonNames;
  final double score;
}

/// Typed result for plant identification. Never contains fake/fallback predictions.
class PlantIdentificationResult {
  const PlantIdentificationResult._({
    this.matches = const [],
    this.errorMessage,
  });

  const PlantIdentificationResult.success(List<PlantMatch> matches)
      : this._(matches: matches);

  const PlantIdentificationResult.failure(String message)
      : this._(errorMessage: message);

  final List<PlantMatch> matches;
  final String? errorMessage;

  bool get isSuccess => errorMessage == null && matches.isNotEmpty;
}

/// Client for the genuine Pl@ntNet v2 identification API.
///
/// Configure the API key securely at build/run time:
/// `flutter run --dart-define=PLANTNET_API_KEY=your_api_key`
class PlantIdentificationService {
  PlantIdentificationService({
    String? apiKey,
    http.Client? client,
  })  : _apiKey = apiKey ?? const String.fromEnvironment('PLANTNET_API_KEY'),
        _client = client ?? http.Client();

  static const String _baseUrl = 'https://my-api.plantnet.org/v2/identify/all';

  final String _apiKey;
  final http.Client _client;

  bool get isConfigured => _apiKey.trim().isNotEmpty;

  /// Sends [image] to Pl@ntNet and returns real predictions or an explicit error.
  /// Never fabricates identification results.
  Future<PlantIdentificationResult> identify(XFile image) async {
    if (!isConfigured) {
      return const PlantIdentificationResult.failure(
        'Plant identification API key is not configured. Pass --dart-define=PLANTNET_API_KEY=YOUR_KEY when running the app.',
      );
    }

    try {
      final uri = Uri.parse('$_baseUrl?api-key=${Uri.encodeQueryComponent(_apiKey)}');
      final request = http.MultipartRequest('POST', uri);
      final bytes = await image.readAsBytes();
      request.files.add(
        http.MultipartFile.fromBytes(
          'images',
          bytes,
          filename: image.name.isNotEmpty ? image.name : 'plant.jpg',
        ),
      );

      final streamedResponse = await _client.send(request).timeout(const Duration(seconds: 25));
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 401 || response.statusCode == 403) {
        return const PlantIdentificationResult.failure(
          'Invalid or unauthorized API key. Please check PLANTNET_API_KEY.',
        );
      }
      if (response.statusCode == 404) {
        return const PlantIdentificationResult.failure(
          'No matching plant species could be identified from this photo.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return PlantIdentificationResult.failure(
          'Plant identification failed (HTTP ${response.statusCode}). Please try again.',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, Object?>) {
        return const PlantIdentificationResult.failure(
          'Unexpected response format from the plant identification API.',
        );
      }

      final rawResults = decoded['results'];
      if (rawResults is! List<Object?> || rawResults.isEmpty) {
        return const PlantIdentificationResult.failure(
          'No matching plant species were returned by the API.',
        );
      }

      final matches = <PlantMatch>[];
      for (final item in rawResults.take(3)) {
        if (item is! Map<String, Object?>) continue;
        final score = (item['score'] as num?)?.toDouble() ?? 0.0;
        final species = item['species'];
        if (species is! Map<String, Object?>) continue;
        final scientificName =
            species['scientificNameWithoutAuthor'] as String? ??
            species['scientificName'] as String? ??
            '';
        if (scientificName.isEmpty) continue;
        final rawCommon = (species['commonNames'] as List<Object?>?) ?? const [];
        matches.add(
          PlantMatch(
            scientificName: scientificName,
            commonNames: rawCommon.map((e) => e.toString()).toList(),
            score: score,
          ),
        );
      }

      if (matches.isEmpty) {
        return const PlantIdentificationResult.failure(
          'The API did not return any usable species matches.',
        );
      }

      return PlantIdentificationResult.success(matches);
    } on http.ClientException {
      return const PlantIdentificationResult.failure(
        'Network error while contacting the plant identification API.',
      );
    } catch (_) {
      return const PlantIdentificationResult.failure(
        'Unable to identify this plant right now. Please try again later.',
      );
    }
  }
}
