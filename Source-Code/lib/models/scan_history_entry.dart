import '../data/toxicity_records/toxicity_record.dart';
import 'pet_model.dart';

/// Persisted record of a previous plant scan and its identification/toxicity result.
class ScanHistoryEntry {
  const ScanHistoryEntry({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required this.confidence,
    required this.scannedAt,
    required this.petType,
    required this.toxicityStatus,
  });

  final String id;
  final String commonName;
  final String scientificName;
  final double confidence;
  final DateTime scannedAt;
  final PetType petType;
  final ToxicityStatus toxicityStatus;

  Map<String, Object?> toJson() => {
        'id': id,
        'commonName': commonName,
        'scientificName': scientificName,
        'confidence': confidence,
        'scannedAt': scannedAt.toIso8601String(),
        'petType': petType.name,
        'toxicityStatus': toxicityStatus.name,
      };

  factory ScanHistoryEntry.fromJson(Map<String, Object?> json) {
    final petName = json['petType'] as String? ?? '';
    final statusName = json['toxicityStatus'] as String? ?? '';

    final petType = PetType.values.firstWhere(
      (p) => p.name == petName,
      orElse: () => PetType.dog,
    );
    final toxicityStatus = ToxicityStatus.values.firstWhere(
      (s) => s.name == statusName,
      orElse: () => ToxicityStatus.unknown,
    );

    return ScanHistoryEntry(
      id: json['id'] as String? ?? DateTime.now().microsecondsSinceEpoch.toString(),
      commonName: json['commonName'] as String? ?? 'Unknown plant',
      scientificName: json['scientificName'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      scannedAt: DateTime.tryParse(json['scannedAt'] as String? ?? '') ?? DateTime.now(),
      petType: petType,
      toxicityStatus: toxicityStatus,
    );
  }
}
