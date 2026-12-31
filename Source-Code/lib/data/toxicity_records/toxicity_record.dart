import '../../models/pet_model.dart';

/// Explicit toxicity status where [unknown] is NEVER treated as safe.
enum ToxicityStatus {
  safe('Pet Safe'),
  caution('Caution'),
  toxic('Toxic'),
  deadly('Deadly'),
  unknown('Unknown — Verify with Vet');

  const ToxicityStatus(this.label);

  final String label;

  /// Only explicitly verified [safe] records return true.
  bool get isVerifiedSafe => this == ToxicityStatus.safe;

  /// True for caution, toxic, deadly, AND unknown records.
  bool get requiresCaution => this != ToxicityStatus.safe;
}

/// Separate per-species toxicity record with dangerous parts, symptoms, and source reference.
class PetToxicityRecord {
  const PetToxicityRecord({
    required this.plantId,
    required this.petType,
    required this.status,
    required this.summary,
    this.dangerousParts = const [],
    this.toxicCompounds = const [],
    this.symptoms = const [],
    this.warning,
    required this.reference,
  });

  final String plantId;
  final PetType petType;
  final ToxicityStatus status;
  final String summary;
  final List<String> dangerousParts;
  final List<String> toxicCompounds;
  final List<String> symptoms;
  final String? warning;
  final String reference;

  /// Returns an explicit [ToxicityStatus.unknown] record instead of assuming safety.
  factory PetToxicityRecord.unknown({
    required String plantId,
    required PetType petType,
  }) {
    return PetToxicityRecord(
      plantId: plantId,
      petType: petType,
      status: ToxicityStatus.unknown,
      summary: 'No verified ${petType.label.toLowerCase()} toxicity data on file. Do not assume this plant is safe.',
      dangerousParts: const ['Unknown — treat all parts with caution'],
      toxicCompounds: const ['Unverified'],
      symptoms: const ['Unverified; monitor closely and contact a veterinarian if ingested'],
      warning: 'Unverified plant: keep out of reach until confirmed safe by a veterinarian.',
      reference: 'Unverified — consult ASPCA Animal Poison Control or your veterinarian',
    );
  }
}

/// Safely looks up a record; never assumes missing data means safe.
PetToxicityRecord lookupToxicityRecord(
  String plantId,
  PetType petType,
  List<PetToxicityRecord> records,
) {
  for (final record in records) {
    if (record.plantId == plantId && record.petType == petType) {
      return record;
    }
  }
  return PetToxicityRecord.unknown(plantId: plantId, petType: petType);
}
