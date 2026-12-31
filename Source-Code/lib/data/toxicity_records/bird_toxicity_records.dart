import '../../models/pet_model.dart';
import 'toxicity_record.dart';

const _aspca = 'ASPCA Animal Poison Control Center (aspca.org/pet-care/animal-poison-control)';
const _aav = 'Association of Avian Veterinarians (aav.org)';

/// Separate toxicity records for birds.
const List<PetToxicityRecord> birdToxicityRecords = [
  PetToxicityRecord(
    plantId: 'spider_plant',
    petType: PetType.bird,
    status: ToxicityStatus.safe,
    summary: 'Generally considered safe around companion birds.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'boston_fern',
    petType: PetType.bird,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic foliage for companion birds.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'aloe_vera',
    petType: PetType.bird,
    status: ToxicityStatus.caution,
    summary: 'Outer leaf latex may irritate a bird’s digestive tract.',
    dangerousParts: ['Latex', 'Outer leaf rind'],
    symptoms: ['Diarrhea', 'Loss of appetite'],
    reference: _aav,
  ),
  PetToxicityRecord(
    plantId: 'pothos',
    petType: PetType.bird,
    status: ToxicityStatus.toxic,
    summary: 'Calcium oxalate crystals can irritate the beak, mouth, and crop.',
    dangerousParts: ['Leaves', 'Stems'],
    symptoms: ['Oral irritation', 'Loss of appetite'],
    reference: _aav,
  ),
  PetToxicityRecord(
    plantId: 'sago_palm',
    petType: PetType.bird,
    status: ToxicityStatus.deadly,
    summary: 'Extremely toxic if seeds or fronds are chewed or ingested.',
    dangerousParts: ['Seeds', 'Leaves'],
    symptoms: ['Lethargy', 'Liver damage'],
    reference: _aav,
  ),
  PetToxicityRecord(
    plantId: 'oleander',
    petType: PetType.bird,
    status: ToxicityStatus.deadly,
    summary: 'Even very small amounts of cardiac glycosides can be fatal to birds.',
    dangerousParts: ['All parts'],
    symptoms: ['Abnormal heart rate', 'Difficulty breathing'],
    reference: _aav,
  ),
  PetToxicityRecord(
    plantId: 'foxglove',
    petType: PetType.bird,
    status: ToxicityStatus.deadly,
    summary: 'Extremely dangerous cardiotoxic plant for birds.',
    dangerousParts: ['All parts'],
    symptoms: ['Abnormal heart rate', 'Difficulty breathing'],
    reference: _aav,
  ),
];

/// Looks up a bird toxicity record; returns [ToxicityStatus.unknown] if not found.
PetToxicityRecord lookupBirdToxicity(String plantId) =>
    lookupToxicityRecord(plantId, PetType.bird, birdToxicityRecords);
