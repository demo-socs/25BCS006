/// Supported companion animal types in PlantSafePet.
enum PetType {
  dog('Dog'),
  cat('Cat'),
  bird('Bird');

  const PetType(this.label);

  final String label;
}

/// Structured pet profile with basic validation.
class Pet {
  Pet({
    required this.id,
    required this.name,
    required this.type,
    this.breed,
    this.weightKg,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Pet id cannot be empty.');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Pet name cannot be empty.');
    }
    if (weightKg != null && weightKg! <= 0) {
      throw ArgumentError.value(weightKg, 'weightKg', 'Weight must be greater than zero.');
    }
  }

  final String id;
  final String name;
  final PetType type;
  final String? breed;
  final double? weightKg;

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'type': type.name,
        'breed': breed,
        'weightKg': weightKg,
      };

  factory Pet.fromJson(Map<String, Object?> json) {
    final typeName = json['type'] as String? ?? '';
    final type = PetType.values.firstWhere(
      (value) => value.name == typeName,
      orElse: () => throw ArgumentError.value(typeName, 'type', 'Unsupported pet type.'),
    );
    return Pet(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      type: type,
      breed: json['breed'] as String?,
      weightKg: (json['weightKg'] as num?)?.toDouble(),
    );
  }
}
