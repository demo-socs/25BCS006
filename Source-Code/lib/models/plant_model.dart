import 'pet_model.dart';
import 'toxicity_model.dart';

/// Structured plant record with per-pet toxicity profiles for dogs, cats, and birds.
class Plant {
  Plant({
    required this.id,
    required this.commonName,
    required this.scientificName,
    required Map<PetType, ToxicityProfile> toxicityByPet,
    List<String> aliases = const [],
    this.description,
    this.imageUrl,
  })  : toxicityByPet = Map.unmodifiable(toxicityByPet),
        aliases = List.unmodifiable(aliases) {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Plant id cannot be empty.');
    }
    if (commonName.trim().isEmpty) {
      throw ArgumentError.value(commonName, 'commonName', 'Common name cannot be empty.');
    }
    if (scientificName.trim().isEmpty) {
      throw ArgumentError.value(scientificName, 'scientificName', 'Scientific name cannot be empty.');
    }
    for (final petType in PetType.values) {
      final profile = this.toxicityByPet[petType];
      if (profile == null) {
        throw ArgumentError(
          'Plant "$commonName" must include a toxicity profile for ${petType.name}.',
        );
      }
      if (profile.petType != petType) {
        throw ArgumentError(
          'Mismatched toxicity profile key (${petType.name}) and profile.petType (${profile.petType.name}).',
        );
      }
    }
  }

  final String id;
  final String commonName;
  final String scientificName;
  final List<String> aliases;
  final String? description;
  final String? imageUrl;
  final Map<PetType, ToxicityProfile> toxicityByPet;

  ToxicityProfile toxicityFor(PetType petType) => toxicityByPet[petType]!;

  bool isSafeFor(PetType petType) => toxicityFor(petType).level == ToxicityLevel.safe;

  bool isToxicTo(PetType petType) => toxicityFor(petType).level.isDangerous;

  bool get isSafeForAllPets => PetType.values.every(isSafeFor);

  Map<String, Object?> toJson() => {
        'id': id,
        'commonName': commonName,
        'scientificName': scientificName,
        'aliases': aliases,
        'description': description,
        'imageUrl': imageUrl,
        'toxicityByPet': {
          for (final entry in toxicityByPet.entries) entry.key.name: entry.value.toJson(),
        },
      };

  factory Plant.fromJson(Map<String, Object?> json) {
    final rawMap = (json['toxicityByPet'] as Map<String, Object?>?) ?? const {};
    final toxicityByPet = <PetType, ToxicityProfile>{};
    for (final entry in rawMap.entries) {
      final petType = PetType.values.firstWhere(
        (value) => value.name == entry.key,
        orElse: () => throw ArgumentError.value(entry.key, 'toxicityByPet', 'Unsupported pet type.'),
      );
      if (entry.value is Map<String, Object?>) {
        toxicityByPet[petType] = ToxicityProfile.fromJson(entry.value! as Map<String, Object?>);
      }
    }

    final rawAliases = (json['aliases'] as List<Object?>?) ?? const [];
    return Plant(
      id: json['id'] as String? ?? '',
      commonName: json['commonName'] as String? ?? '',
      scientificName: json['scientificName'] as String? ?? '',
      aliases: rawAliases.map((e) => e.toString()).toList(),
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      toxicityByPet: toxicityByPet,
    );
  }
}
