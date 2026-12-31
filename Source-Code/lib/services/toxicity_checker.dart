import '../data/toxicity_records/bird_toxicity_records.dart';
import '../data/toxicity_records/cat_toxicity_records.dart';
import '../data/toxicity_records/dog_toxicity_records.dart';
import '../data/toxicity_records/toxicity_record.dart';
import '../models/pet_model.dart';

/// Independent toxicity check results for dogs, cats, and birds.
class ToxicityCheckReport {
  const ToxicityCheckReport({
    required this.plantId,
    required this.dog,
    required this.cat,
    required this.bird,
  });

  final String plantId;
  final PetToxicityRecord dog;
  final PetToxicityRecord cat;
  final PetToxicityRecord bird;

  PetToxicityRecord forPet(PetType type) => switch (type) {
        PetType.dog => dog,
        PetType.cat => cat,
        PetType.bird => bird,
      };

  List<PetToxicityRecord> get all => [dog, cat, bird];
}

/// Independently checks plant toxicity for dogs, cats, and birds.
/// Never assumes missing or unverified records are safe.
class ToxicityChecker {
  const ToxicityChecker();

  /// Checks toxicity for a single [petType].
  PetToxicityRecord checkForPet(String plantId, PetType petType) {
    final normalizedId = plantId.trim().toLowerCase();
    if (normalizedId.isEmpty) {
      return PetToxicityRecord.unknown(plantId: normalizedId, petType: petType);
    }

    return switch (petType) {
      PetType.dog => lookupDogToxicity(normalizedId),
      PetType.cat => lookupCatToxicity(normalizedId),
      PetType.bird => lookupBirdToxicity(normalizedId),
    };
  }

  /// Checks toxicity independently for dogs, cats, and birds.
  ToxicityCheckReport checkAll(String plantId) {
    return ToxicityCheckReport(
      plantId: plantId,
      dog: checkForPet(plantId, PetType.dog),
      cat: checkForPet(plantId, PetType.cat),
      bird: checkForPet(plantId, PetType.bird),
    );
  }
}
