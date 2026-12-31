import '../../models/pet_model.dart';
import 'toxicity_record.dart';

const _aspca = 'ASPCA Animal Poison Control Center (aspca.org/pet-care/animal-poison-control)';
const _merck = 'Merck Veterinary Manual — Toxicology (merckvetmanual.com)';

/// Separate toxicity records for dogs.
const List<PetToxicityRecord> dogToxicityRecords = [
  PetToxicityRecord(
    plantId: 'spider_plant',
    petType: PetType.dog,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to dogs.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'areca_palm',
    petType: PetType.dog,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to dogs.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'boston_fern',
    petType: PetType.dog,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to dogs.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'aloe_vera',
    petType: PetType.dog,
    status: ToxicityStatus.caution,
    summary: 'Saponins in the leaf latex can cause mild to moderate GI upset.',
    dangerousParts: ['Latex', 'Outer leaf rind'],
    symptoms: ['Vomiting', 'Diarrhea', 'Lethargy'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'snake_plant',
    petType: PetType.dog,
    status: ToxicityStatus.caution,
    summary: 'Contains saponins that can cause nausea and vomiting if chewed.',
    dangerousParts: ['Leaves'],
    symptoms: ['Vomiting', 'Diarrhea', 'Excessive drooling'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'pothos',
    petType: PetType.dog,
    status: ToxicityStatus.toxic,
    summary: 'Insoluble calcium oxalate crystals irritate the mouth and stomach.',
    dangerousParts: ['Leaves', 'Stems'],
    symptoms: ['Oral irritation', 'Excessive drooling', 'Vomiting'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'peace_lily',
    petType: PetType.dog,
    status: ToxicityStatus.toxic,
    summary: 'Causes oral burning, drooling, and vomiting in dogs.',
    dangerousParts: ['Leaves', 'Stems', 'Flowers'],
    symptoms: ['Oral irritation', 'Excessive drooling', 'Vomiting'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'sago_palm',
    petType: PetType.dog,
    status: ToxicityStatus.deadly,
    summary: 'Contains cycasin, which can cause rapid liver failure and death.',
    dangerousParts: ['Seeds', 'Leaves', 'Roots'],
    symptoms: ['Vomiting', 'Tremors or seizures', 'Liver damage'],
    reference: _merck,
  ),
  PetToxicityRecord(
    plantId: 'oleander',
    petType: PetType.dog,
    status: ToxicityStatus.deadly,
    summary: 'Contains potent cardiac glycosides capable of causing fatal arrhythmias.',
    dangerousParts: ['All parts'],
    symptoms: ['Vomiting', 'Abnormal heart rate', 'Lethargy'],
    reference: _merck,
  ),
  PetToxicityRecord(
    plantId: 'foxglove',
    petType: PetType.dog,
    status: ToxicityStatus.deadly,
    summary: 'Cardiotoxic plant requiring immediate emergency veterinary care.',
    dangerousParts: ['All parts'],
    symptoms: ['Vomiting', 'Abnormal heart rate', 'Seizures'],
    reference: _merck,
  ),
];

/// Looks up a dog toxicity record; returns [ToxicityStatus.unknown] if not found.
PetToxicityRecord lookupDogToxicity(String plantId) =>
    lookupToxicityRecord(plantId, PetType.dog, dogToxicityRecords);
