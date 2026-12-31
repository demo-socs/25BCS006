import '../../models/pet_model.dart';
import 'toxicity_record.dart';

const _aspca = 'ASPCA Animal Poison Control Center (aspca.org/pet-care/animal-poison-control)';
const _merck = 'Merck Veterinary Manual — Toxicology (merckvetmanual.com)';

/// Separate toxicity records for cats.
const List<PetToxicityRecord> catToxicityRecords = [
  PetToxicityRecord(
    plantId: 'spider_plant',
    petType: PetType.cat,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to cats.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'areca_palm',
    petType: PetType.cat,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to cats.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'boston_fern',
    petType: PetType.cat,
    status: ToxicityStatus.safe,
    summary: 'Non-toxic to cats.',
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'aloe_vera',
    petType: PetType.cat,
    status: ToxicityStatus.caution,
    summary: 'Saponins in leaf latex can cause GI upset and lethargy.',
    dangerousParts: ['Latex', 'Outer leaf rind'],
    symptoms: ['Vomiting', 'Diarrhea', 'Lethargy'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'pothos',
    petType: PetType.cat,
    status: ToxicityStatus.toxic,
    summary: 'Calcium oxalate crystals cause intense mouth irritation and vomiting.',
    dangerousParts: ['Leaves', 'Stems'],
    symptoms: ['Oral irritation', 'Excessive drooling', 'Vomiting'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'peace_lily',
    petType: PetType.cat,
    status: ToxicityStatus.toxic,
    summary: 'Irritates the mouth, throat, and stomach in cats.',
    dangerousParts: ['Leaves', 'Stems', 'Flowers'],
    symptoms: ['Oral irritation', 'Excessive drooling', 'Vomiting'],
    reference: _aspca,
  ),
  PetToxicityRecord(
    plantId: 'easter_lily',
    petType: PetType.cat,
    status: ToxicityStatus.deadly,
    summary: 'Extremely toxic to cats; even tiny amounts of pollen can cause fatal kidney failure.',
    dangerousParts: ['All parts', 'Pollen', 'Vase water'],
    symptoms: ['Vomiting', 'Lethargy', 'Acute kidney injury'],
    reference: _merck,
  ),
  PetToxicityRecord(
    plantId: 'sago_palm',
    petType: PetType.cat,
    status: ToxicityStatus.deadly,
    summary: 'Contains cycasin causing severe liver failure and death.',
    dangerousParts: ['Seeds', 'Leaves', 'Roots'],
    symptoms: ['Vomiting', 'Tremors or seizures', 'Liver damage'],
    reference: _merck,
  ),
  PetToxicityRecord(
    plantId: 'oleander',
    petType: PetType.cat,
    status: ToxicityStatus.deadly,
    summary: 'Cardiotoxic shrub; seek emergency veterinary care immediately.',
    dangerousParts: ['All parts'],
    symptoms: ['Vomiting', 'Abnormal heart rate', 'Lethargy'],
    reference: _merck,
  ),
];

/// Looks up a cat toxicity record; returns [ToxicityStatus.unknown] if not found.
PetToxicityRecord lookupCatToxicity(String plantId) =>
    lookupToxicityRecord(plantId, PetType.cat, catToxicityRecords);
