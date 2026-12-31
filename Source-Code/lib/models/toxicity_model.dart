import 'pet_model.dart';
import 'symptom_model.dart';

/// Toxicity classification for a specific pet species.
enum ToxicityLevel {
  safe('Pet Safe'),
  caution('Caution'),
  toxic('Toxic'),
  deadly('Deadly');

  const ToxicityLevel(this.label);

  final String label;

  bool get isDangerous => this == ToxicityLevel.toxic || this == ToxicityLevel.deadly;
}

/// Relationship linking a [PetType] to a plant's toxicity details and [Symptom]s.
class ToxicityProfile {
  ToxicityProfile({
    required this.petType,
    required this.level,
    required this.summary,
    List<String> toxicParts = const [],
    List<Symptom> symptoms = const [],
    this.firstAidAdvice,
  })  : toxicParts = List.unmodifiable(toxicParts),
        symptoms = List.unmodifiable(symptoms) {
    if (summary.trim().isEmpty) {
      throw ArgumentError.value(summary, 'summary', 'Toxicity summary cannot be empty.');
    }
    if (level.isDangerous && this.symptoms.isEmpty) {
      throw ArgumentError(
        'Dangerous toxicity profiles (${level.name}) for ${petType.name} must list at least one symptom.',
      );
    }
  }

  final PetType petType;
  final ToxicityLevel level;
  final String summary;
  final List<String> toxicParts;
  final List<Symptom> symptoms;
  final String? firstAidAdvice;

  bool get hasSevereSymptoms =>
      symptoms.any((symptom) => symptom.severity == SymptomSeverity.severe || symptom.requiresImmediateVetCare);

  Map<String, Object?> toJson() => {
        'petType': petType.name,
        'level': level.name,
        'summary': summary,
        'toxicParts': toxicParts,
        'symptoms': symptoms.map((s) => s.toJson()).toList(),
        'firstAidAdvice': firstAidAdvice,
      };

  factory ToxicityProfile.fromJson(Map<String, Object?> json) {
    final petTypeName = json['petType'] as String? ?? '';
    final levelName = json['level'] as String? ?? '';
    final petType = PetType.values.firstWhere(
      (value) => value.name == petTypeName,
      orElse: () => throw ArgumentError.value(petTypeName, 'petType', 'Unsupported pet type.'),
    );
    final level = ToxicityLevel.values.firstWhere(
      (value) => value.name == levelName,
      orElse: () => throw ArgumentError.value(levelName, 'level', 'Invalid toxicity level.'),
    );

    final rawParts = (json['toxicParts'] as List<Object?>?) ?? const [];
    final rawSymptoms = (json['symptoms'] as List<Object?>?) ?? const [];

    return ToxicityProfile(
      petType: petType,
      level: level,
      summary: json['summary'] as String? ?? '',
      toxicParts: rawParts.map((e) => e.toString()).toList(),
      symptoms: rawSymptoms
          .whereType<Map<String, Object?>>()
          .map(Symptom.fromJson)
          .toList(),
      firstAidAdvice: json['firstAidAdvice'] as String?,
    );
  }
}
