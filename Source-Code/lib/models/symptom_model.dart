/// Severity grading for plant-related pet symptoms.
enum SymptomSeverity {
  mild('Mild'),
  moderate('Moderate'),
  severe('Severe');

  const SymptomSeverity(this.label);

  final String label;
}

/// Describes a clinical sign or symptom caused by plant exposure.
class Symptom {
  Symptom({
    required this.id,
    required this.name,
    required this.description,
    required this.severity,
    this.requiresImmediateVetCare = false,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Symptom id cannot be empty.');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Symptom name cannot be empty.');
    }
    if (description.trim().isEmpty) {
      throw ArgumentError.value(description, 'description', 'Symptom description cannot be empty.');
    }
  }

  final String id;
  final String name;
  final String description;
  final SymptomSeverity severity;
  final bool requiresImmediateVetCare;

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'severity': severity.name,
        'requiresImmediateVetCare': requiresImmediateVetCare,
      };

  factory Symptom.fromJson(Map<String, Object?> json) {
    final severityName = json['severity'] as String? ?? '';
    final severity = SymptomSeverity.values.firstWhere(
      (value) => value.name == severityName,
      orElse: () => throw ArgumentError.value(severityName, 'severity', 'Invalid symptom severity.'),
    );
    return Symptom(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      severity: severity,
      requiresImmediateVetCare: json['requiresImmediateVetCare'] as bool? ?? false,
    );
  }
}
