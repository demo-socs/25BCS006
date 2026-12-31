import '../data/plant_database.dart';
import '../models/models.dart';

/// Returns only plants explicitly verified as [ToxicityLevel.safe] for [petType].
/// Caution, toxic, deadly, and unknown plants are strictly excluded.
List<Plant> getPetSafeRecommendations(PetType petType, {int? limit}) {
  final safePlants = plantDatabase
      .where((plant) => plant.toxicityFor(petType).level == ToxicityLevel.safe)
      .toList();
  if (limit != null && limit > 0 && safePlants.length > limit) {
    return safePlants.sublist(0, limit);
  }
  return safePlants;
}

/// Returns only plants verified as safe for dogs, cats, AND birds.
List<Plant> getUniversalSafeRecommendations({int? limit}) {
  final safePlants = plantDatabase.where((plant) => plant.isSafeForAllPets).toList();
  if (limit != null && limit > 0 && safePlants.length > limit) {
    return safePlants.sublist(0, limit);
  }
  return safePlants;
}
