import '../models/models.dart';

/// Reusable clinical symptom definitions aligned with common veterinary references.
abstract final class CommonSymptoms {
  static final oralIrritation = Symptom(
    id: 'oral_irritation',
    name: 'Oral irritation',
    description: 'Burning, redness, or swelling of the mouth, tongue, or lips.',
    severity: SymptomSeverity.moderate,
  );
  static final drooling = Symptom(
    id: 'drooling',
    name: 'Excessive drooling',
    description: 'Hypersalivation or foaming around the mouth.',
    severity: SymptomSeverity.mild,
  );
  static final vomiting = Symptom(
    id: 'vomiting',
    name: 'Vomiting',
    description: 'Mild to persistent stomach upset and vomiting.',
    severity: SymptomSeverity.moderate,
  );
  static final diarrhea = Symptom(
    id: 'diarrhea',
    name: 'Diarrhea',
    description: 'Loose stools or gastrointestinal distress.',
    severity: SymptomSeverity.moderate,
  );
  static final lethargy = Symptom(
    id: 'lethargy',
    name: 'Lethargy',
    description: 'Unusual tiredness, weakness, or depression.',
    severity: SymptomSeverity.moderate,
  );
  static final kidneyFailure = Symptom(
    id: 'kidney_failure',
    name: 'Acute kidney injury',
    description: 'Severe renal damage that can be fatal without rapid vet care.',
    severity: SymptomSeverity.severe,
    requiresImmediateVetCare: true,
  );
  static final heartArrhythmia = Symptom(
    id: 'heart_arrhythmia',
    name: 'Abnormal heart rate',
    description: 'Irregular or dangerously slow/fast heartbeat.',
    severity: SymptomSeverity.severe,
    requiresImmediateVetCare: true,
  );
  static final breathingDifficulty = Symptom(
    id: 'breathing_difficulty',
    name: 'Difficulty breathing',
    description: 'Labored breathing or swelling of the airway.',
    severity: SymptomSeverity.severe,
    requiresImmediateVetCare: true,
  );
  static final seizures = Symptom(
    id: 'seizures',
    name: 'Tremors or seizures',
    description: 'Neurological signs including shaking, loss of coordination, or seizures.',
    severity: SymptomSeverity.severe,
    requiresImmediateVetCare: true,
  );
  static final liverDamage = Symptom(
    id: 'liver_damage',
    name: 'Liver damage',
    description: 'Jaundice, weakness, and potential hepatic failure.',
    severity: SymptomSeverity.severe,
    requiresImmediateVetCare: true,
  );
  static final appetiteLoss = Symptom(
    id: 'appetite_loss',
    name: 'Loss of appetite',
    description: 'Refusal to eat or drink after exposure.',
    severity: SymptomSeverity.mild,
  );
  static final skinIrritation = Symptom(
    id: 'skin_irritation',
    name: 'Skin irritation',
    description: 'Contact dermatitis, redness, or itching from sap exposure.',
    severity: SymptomSeverity.mild,
  );
}

ToxicityProfile _safe(PetType pet, String summary) => ToxicityProfile(
      petType: pet,
      level: ToxicityLevel.safe,
      summary: summary,
    );

ToxicityProfile _caution(PetType pet, String summary, List<String> parts, List<Symptom> symptoms, [String? advice]) =>
    ToxicityProfile(
      petType: pet,
      level: ToxicityLevel.caution,
      summary: summary,
      toxicParts: parts,
      symptoms: symptoms,
      firstAidAdvice: advice ?? 'Rinse mouth with water and monitor closely. Call your vet if symptoms persist.',
    );

ToxicityProfile _toxic(PetType pet, String summary, List<String> parts, List<Symptom> symptoms, [String? advice]) =>
    ToxicityProfile(
      petType: pet,
      level: ToxicityLevel.toxic,
      summary: summary,
      toxicParts: parts,
      symptoms: symptoms,
      firstAidAdvice: advice ?? 'Remove plant material and contact your veterinarian or poison control hotline.',
    );

ToxicityProfile _deadly(PetType pet, String summary, List<String> parts, List<Symptom> symptoms, [String? advice]) =>
    ToxicityProfile(
      petType: pet,
      level: ToxicityLevel.deadly,
      summary: summary,
      toxicParts: parts,
      symptoms: symptoms,
      firstAidAdvice: advice ?? 'Emergency: seek immediate veterinary care. Bring a sample or photo of the plant.',
    );

Plant _allSafe({
  required String id,
  required String commonName,
  required String scientificName,
  required String description,
  List<String> aliases = const [],
}) =>
    Plant(
      id: id,
      commonName: commonName,
      scientificName: scientificName,
      description: description,
      aliases: aliases,
      toxicityByPet: {
        PetType.dog: _safe(PetType.dog, 'Non-toxic to dogs.'),
        PetType.cat: _safe(PetType.cat, 'Non-toxic to cats.'),
        PetType.bird: _safe(PetType.bird, 'Generally safe around pet birds.'),
      },
    );

Plant _calciumOxalate({
  required String id,
  required String commonName,
  required String scientificName,
  required String description,
  List<String> aliases = const [],
}) =>
    Plant(
      id: id,
      commonName: commonName,
      scientificName: scientificName,
      description: description,
      aliases: aliases,
      toxicityByPet: {
        PetType.dog: _toxic(
          PetType.dog,
          'Contains insoluble calcium oxalate crystals that irritate the mouth and stomach.',
          ['Leaves', 'Stems'],
          [CommonSymptoms.oralIrritation, CommonSymptoms.drooling, CommonSymptoms.vomiting],
        ),
        PetType.cat: _toxic(
          PetType.cat,
          'Contains insoluble calcium oxalate crystals causing oral pain and vomiting.',
          ['Leaves', 'Stems'],
          [CommonSymptoms.oralIrritation, CommonSymptoms.drooling, CommonSymptoms.vomiting],
        ),
        PetType.bird: _toxic(
          PetType.bird,
          'Can irritate the beak, mouth, and digestive tract of birds.',
          ['Leaves', 'Stems'],
          [CommonSymptoms.oralIrritation, CommonSymptoms.appetiteLoss],
        ),
      },
    );

/// Curated offline database of 42 common indoor and outdoor plants.
final List<Plant> plantDatabase = List.unmodifiable([
  // --- PET-SAFE INDOOR & OUTDOOR PLANTS (16) ---
  _allSafe(
    id: 'spider_plant',
    commonName: 'Spider Plant',
    scientificName: 'Chlorophytum comosum',
    aliases: ['Airplane Plant', 'Ribbon Plant'],
    description: 'Popular hanging indoor plant with arching green-and-white variegated leaves.',
  ),
  _allSafe(
    id: 'areca_palm',
    commonName: 'Areca Palm',
    scientificName: 'Dypsis lutescens',
    aliases: ['Butterfly Palm', 'Golden Cane Palm'],
    description: 'Airy indoor palm that adds tropical height and is safe for curious pets.',
  ),
  _allSafe(
    id: 'boston_fern',
    commonName: 'Boston Fern',
    scientificName: 'Nephrolepis exaltata',
    aliases: ['Sword Fern'],
    description: 'Lush, feathery fern commonly grown indoors in hanging baskets or shaded patios.',
  ),
  _allSafe(
    id: 'parlor_palm',
    commonName: 'Parlor Palm',
    scientificName: 'Chamaedorea elegans',
    aliases: ['Neanthe Bella Palm'],
    description: 'Compact, slow-growing indoor palm ideal for low-light rooms.',
  ),
  _allSafe(
    id: 'calathea_orbifolia',
    commonName: 'Calathea',
    scientificName: 'Calathea orbifolia',
    aliases: ['Prayer Plant', 'Peacock Plant'],
    description: 'Ornamental indoor foliage plant prized for its striped, patterned leaves.',
  ),
  _allSafe(
    id: 'maranta',
    commonName: 'Prayer Plant',
    scientificName: 'Maranta leuconeura',
    description: 'Low-growing houseplant whose leaves fold upward at night.',
  ),
  _allSafe(
    id: 'african_violet',
    commonName: 'African Violet',
    scientificName: 'Saintpaulia ionantha',
    description: 'Compact flowering houseplant with velvety leaves and purple, pink, or white blooms.',
  ),
  _allSafe(
    id: 'christmas_cactus',
    commonName: 'Christmas Cactus',
    scientificName: 'Schlumbergera bridgesii',
    aliases: ['Holiday Cactus'],
    description: 'Spineless trailing cactus that produces bright tubular flowers in winter.',
  ),
  _allSafe(
    id: 'peperomia',
    commonName: 'Peperomia',
    scientificName: 'Peperomia obtusifolia',
    aliases: ['Baby Rubber Plant'],
    description: 'Small, waxy-leafed houseplant unrelated to the toxic Ficus rubber tree.',
  ),
  _allSafe(
    id: 'polka_dot_plant',
    commonName: 'Polka Dot Plant',
    scientificName: 'Hypoestes phyllostachya',
    description: 'Colorful foliage plant speckled with pink, white, or red spots.',
  ),
  _allSafe(
    id: 'money_tree',
    commonName: 'Money Tree',
    scientificName: 'Pachira aquatica',
    aliases: ['Malabar Chestnut'],
    description: 'Braided-trunk indoor tree with glossy palmate leaves.',
  ),
  _allSafe(
    id: 'haworthia',
    commonName: 'Zebra Haworthia',
    scientificName: 'Haworthiopsis attenuata',
    description: 'Small striped succulent often mistaken for aloe, but safe for pets.',
  ),
  _allSafe(
    id: 'basil',
    commonName: 'Basil',
    scientificName: 'Ocimum basilicum',
    description: 'Common culinary herb grown in kitchens and sunny outdoor gardens.',
  ),
  _allSafe(
    id: 'rosemary',
    commonName: 'Rosemary',
    scientificName: 'Salvia rosmarinus',
    description: 'Fragrant evergreen herb widely grown in outdoor beds and patio pots.',
  ),
  _allSafe(
    id: 'sunflower',
    commonName: 'Sunflower',
    scientificName: 'Helianthus annuus',
    description: 'Tall outdoor flowering annual with large yellow blooms.',
  ),
  _allSafe(
    id: 'marigold',
    commonName: 'Marigold',
    scientificName: 'Tagetes erecta',
    description: 'Bright orange and yellow garden flower often used as a companion plant.',
  ),

  // --- CAUTION / MILDLY IRRITATING PLANTS (5) ---
  Plant(
    id: 'aloe_vera',
    commonName: 'Aloe Vera',
    scientificName: 'Aloe barbadensis miller',
    description: 'Succulent houseplant valued for its soothing gel, though its latex is irritating when eaten.',
    toxicityByPet: {
      PetType.dog: _caution(PetType.dog, 'Saponins in the leaf latex can cause mild GI upset.', ['Latex', 'Outer leaf'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.cat: _caution(PetType.cat, 'Saponins can cause vomiting, diarrhea, and lethargy.', ['Latex', 'Outer leaf'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.bird: _caution(PetType.bird, 'Outer leaf latex may irritate a bird’s digestive tract.', ['Latex', 'Outer leaf'], [CommonSymptoms.diarrhea, CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'jade_plant',
    commonName: 'Jade Plant',
    scientificName: 'Crassula ovata',
    aliases: ['Dollar Plant'],
    description: 'Popular thick-leafed indoor succulent that can cause vomiting and weakness if ingested.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Toxic if chewed; causes vomiting and lethargy.', ['Leaves', 'Stems'], [CommonSymptoms.vomiting, CommonSymptoms.lethargy]),
      PetType.cat: _toxic(PetType.cat, 'Toxic to cats; may cause vomiting and incoordination.', ['Leaves', 'Stems'], [CommonSymptoms.vomiting, CommonSymptoms.lethargy]),
      PetType.bird: _caution(PetType.bird, 'Can cause mild digestive upset in birds.', ['Leaves'], [CommonSymptoms.appetiteLoss, CommonSymptoms.diarrhea]),
    },
  ),
  Plant(
    id: 'snake_plant',
    commonName: 'Snake Plant',
    scientificName: 'Dracaena trifasciata',
    aliases: ['Mother-in-Law’s Tongue', 'Sansevieria'],
    description: 'Hardy upright indoor plant with sword-shaped variegated leaves.',
    toxicityByPet: {
      PetType.dog: _caution(PetType.dog, 'Contains saponins causing mild nausea and vomiting.', ['Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.drooling]),
      PetType.cat: _caution(PetType.cat, 'Contains saponins causing mild GI upset.', ['Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.drooling]),
      PetType.bird: _caution(PetType.bird, 'Sap may cause digestive irritation if nibbled.', ['Leaves'], [CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'chrysanthemum',
    commonName: 'Chrysanthemum',
    scientificName: 'Chrysanthemum morifolium',
    aliases: ['Mum'],
    description: 'Popular autumn garden flower containing pyrethrins and sesquiterpenes.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Causes GI upset, drooling, and mild skin irritation.', ['Leaves', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.drooling, CommonSymptoms.skinIrritation]),
      PetType.cat: _toxic(PetType.cat, 'Causes vomiting, diarrhea, and drooling.', ['Leaves', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.drooling]),
      PetType.bird: _caution(PetType.bird, 'May irritate skin and digestive tract.', ['Flowers', 'Leaves'], [CommonSymptoms.skinIrritation, CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'lavender',
    commonName: 'Lavender',
    scientificName: 'Lavandula angustifolia',
    description: 'Aromatic outdoor perennial herb containing linalool in low concentrations.',
    toxicityByPet: {
      PetType.dog: _caution(PetType.dog, 'Large amounts may cause nausea or mild vomiting.', ['Leaves', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.appetiteLoss]),
      PetType.cat: _caution(PetType.cat, 'Contains linalool which can cause nausea in cats.', ['Leaves', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.drooling]),
      PetType.bird: _safe(PetType.bird, 'Generally safe in small ambient amounts; avoid concentrated oils.'),
    },
  ),

  // --- TOXIC INDOOR PLANTS (11) ---
  _calciumOxalate(
    id: 'pothos',
    commonName: 'Pothos',
    scientificName: 'Epipremnum aureum',
    aliases: ['Devil’s Ivy', 'Golden Pothos'],
    description: 'Fast-growing trailing vine widely kept in homes and offices.',
  ),
  _calciumOxalate(
    id: 'philodendron',
    commonName: 'Heartleaf Philodendron',
    scientificName: 'Philodendron hederaceum',
    description: 'Trailing indoor vine with glossy heart-shaped leaves.',
  ),
  _calciumOxalate(
    id: 'monstera',
    commonName: 'Monstera',
    scientificName: 'Monstera deliciosa',
    aliases: ['Swiss Cheese Plant'],
    description: 'Large tropical houseplant known for its dramatic split leaves.',
  ),
  _calciumOxalate(
    id: 'dieffenbachia',
    commonName: 'Dumb Cane',
    scientificName: 'Dieffenbachia seguine',
    description: 'Broad-leafed indoor plant whose sap can cause severe mouth swelling.',
  ),
  _calciumOxalate(
    id: 'zz_plant',
    commonName: 'ZZ Plant',
    scientificName: 'Zamioculcas zamiifolia',
    description: 'Drought-tolerant indoor plant with glossy dark green leaflets.',
  ),
  _calciumOxalate(
    id: 'peace_lily',
    commonName: 'Peace Lily',
    scientificName: 'Spathiphyllum wallisii',
    description: 'Shade-loving houseplant with white spathes and dark glossy leaves.',
  ),
  _calciumOxalate(
    id: 'elephant_ear',
    commonName: 'Elephant Ear',
    scientificName: 'Alocasia macrorrhizos',
    description: 'Tropical plant with oversized arrow-shaped leaves grown indoors or outdoors.',
  ),
  _calciumOxalate(
    id: 'caladium',
    commonName: 'Caladium',
    scientificName: 'Caladium bicolor',
    aliases: ['Angel Wings'],
    description: 'Vibrant ornamental foliage plant with pink, red, and white leaves.',
  ),
  _calciumOxalate(
    id: 'arrowhead_plant',
    commonName: 'Arrowhead Plant',
    scientificName: 'Syngonium podophyllum',
    description: 'Climbing indoor plant with arrow-shaped green or variegated leaves.',
  ),
  Plant(
    id: 'english_ivy',
    commonName: 'English Ivy',
    scientificName: 'Hedera helix',
    description: 'Climbing vine grown both indoors and on outdoor walls and fences.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Foliage is more toxic than berries; causes GI upset.', ['Leaves', 'Berries'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.drooling]),
      PetType.cat: _toxic(PetType.cat, 'Causes vomiting, abdominal pain, and hypersalivation.', ['Leaves', 'Berries'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.drooling]),
      PetType.bird: _toxic(PetType.bird, 'Sap and leaves irritate the beak and GI tract.', ['Leaves', 'Sap'], [CommonSymptoms.oralIrritation, CommonSymptoms.diarrhea]),
    },
  ),
  Plant(
    id: 'rubber_plant',
    commonName: 'Rubber Plant',
    scientificName: 'Ficus elastica',
    aliases: ['Indian Rubber Fig'],
    description: 'Popular indoor tree with thick glossy leaves and milky sap.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Milky sap causes skin and GI irritation.', ['Sap', 'Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.drooling, CommonSymptoms.skinIrritation]),
      PetType.cat: _toxic(PetType.cat, 'Irritates mouth, skin, and digestive tract.', ['Sap', 'Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.oralIrritation, CommonSymptoms.skinIrritation]),
      PetType.bird: _toxic(PetType.bird, 'Sap can irritate the mouth and crop.', ['Sap', 'Leaves'], [CommonSymptoms.oralIrritation, CommonSymptoms.appetiteLoss]),
    },
  ),

  // --- TOXIC & DEADLY OUTDOOR PLANTS (10) ---
  Plant(
    id: 'easter_lily',
    commonName: 'Easter Lily',
    scientificName: 'Lilium longiflorum',
    description: 'White trumpet-shaped flower extremely dangerous to cats even in tiny amounts.',
    toxicityByPet: {
      PetType.dog: _caution(PetType.dog, 'Usually causes mild GI upset in dogs.', ['Leaves', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.drooling]),
      PetType.cat: _deadly(PetType.cat, 'Extremely toxic to cats; pollen or leaves can cause fatal kidney failure.', ['All parts', 'Pollen'], [CommonSymptoms.vomiting, CommonSymptoms.lethargy, CommonSymptoms.kidneyFailure]),
      PetType.bird: _toxic(PetType.bird, 'Can cause severe GI distress in birds.', ['Leaves', 'Flowers'], [CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
    },
  ),
  Plant(
    id: 'sago_palm',
    commonName: 'Sago Palm',
    scientificName: 'Cycas revoluta',
    description: 'Ornamental cycad commonly used in landscaping; seeds are especially lethal.',
    toxicityByPet: {
      PetType.dog: _deadly(PetType.dog, 'Contains cycasin causing severe liver failure and death.', ['Seeds', 'Leaves', 'Roots'], [CommonSymptoms.vomiting, CommonSymptoms.seizures, CommonSymptoms.liverDamage]),
      PetType.cat: _deadly(PetType.cat, 'Contains cycasin causing rapid liver failure.', ['Seeds', 'Leaves', 'Roots'], [CommonSymptoms.vomiting, CommonSymptoms.seizures, CommonSymptoms.liverDamage]),
      PetType.bird: _deadly(PetType.bird, 'Extremely toxic if seeds or fronds are chewed.', ['Seeds', 'Leaves'], [CommonSymptoms.lethargy, CommonSymptoms.liverDamage]),
    },
  ),
  Plant(
    id: 'oleander',
    commonName: 'Oleander',
    scientificName: 'Nerium oleander',
    description: 'Flowering outdoor shrub containing potent cardiac glycosides.',
    toxicityByPet: {
      PetType.dog: _deadly(PetType.dog, 'Cardiotoxic shrub that can cause fatal arrhythmias.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.heartArrhythmia, CommonSymptoms.lethargy]),
      PetType.cat: _deadly(PetType.cat, 'Cardiotoxic shrub; seek emergency vet care immediately.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.heartArrhythmia, CommonSymptoms.lethargy]),
      PetType.bird: _deadly(PetType.bird, 'Even tiny amounts can be fatal to birds.', ['All parts'], [CommonSymptoms.heartArrhythmia, CommonSymptoms.breathingDifficulty]),
    },
  ),
  Plant(
    id: 'azalea',
    commonName: 'Azalea',
    scientificName: 'Rhododendron simsii',
    description: 'Popular flowering shrub containing grayanotoxins.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Grayanotoxins affect the heart and nervous system.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.heartArrhythmia]),
      PetType.cat: _toxic(PetType.cat, 'Can cause severe GI, cardiac, and neurological signs.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.heartArrhythmia, CommonSymptoms.seizures]),
      PetType.bird: _toxic(PetType.bird, 'Highly irritating and cardiotoxic to birds.', ['Leaves', 'Flowers'], [CommonSymptoms.heartArrhythmia, CommonSymptoms.lethargy]),
    },
  ),
  Plant(
    id: 'tulip',
    commonName: 'Tulip',
    scientificName: 'Tulipa gesneriana',
    description: 'Spring-blooming garden bulb plant; the bulb holds the highest toxin concentration.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Tulipalin A in bulbs causes GI upset and drooling.', ['Bulb', 'Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.drooling, CommonSymptoms.diarrhea]),
      PetType.cat: _toxic(PetType.cat, 'Bulbs can cause severe vomiting and depression.', ['Bulb', 'Leaves'], [CommonSymptoms.vomiting, CommonSymptoms.drooling, CommonSymptoms.lethargy]),
      PetType.bird: _toxic(PetType.bird, 'Bulb ingestion can cause digestive distress.', ['Bulb'], [CommonSymptoms.diarrhea, CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'daffodil',
    commonName: 'Daffodil',
    scientificName: 'Narcissus pseudonarcissus',
    description: 'Bright yellow spring flower containing lycorine, concentrated in the bulbs.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Causes vomiting, diarrhea, and potential heart issues.', ['Bulb', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.heartArrhythmia]),
      PetType.cat: _toxic(PetType.cat, 'Bulbs and stems can trigger severe GI and cardiac signs.', ['Bulb', 'Stems'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.heartArrhythmia]),
      PetType.bird: _toxic(PetType.bird, 'Toxic if bulbs or stems are chewed.', ['Bulb', 'Stems'], [CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
    },
  ),
  Plant(
    id: 'foxglove',
    commonName: 'Foxglove',
    scientificName: 'Digitalis purpurea',
    description: 'Tall garden flower with bell-shaped blooms containing cardiac glycosides.',
    toxicityByPet: {
      PetType.dog: _deadly(PetType.dog, 'Cardiac glycosides can cause fatal heart failure.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.heartArrhythmia, CommonSymptoms.seizures]),
      PetType.cat: _deadly(PetType.cat, 'Highly cardiotoxic; requires immediate vet intervention.', ['All parts'], [CommonSymptoms.vomiting, CommonSymptoms.heartArrhythmia, CommonSymptoms.seizures]),
      PetType.bird: _deadly(PetType.bird, 'Extremely dangerous cardiotoxic plant for birds.', ['All parts'], [CommonSymptoms.heartArrhythmia, CommonSymptoms.breathingDifficulty]),
    },
  ),
  Plant(
    id: 'hydrangea',
    commonName: 'Hydrangea',
    scientificName: 'Hydrangea macrophylla',
    description: 'Outdoor shrub with large clustered blooms containing cyanogenic glycosides.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Usually causes mild to moderate GI upset.', ['Leaves', 'Buds', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.cat: _toxic(PetType.cat, 'Can cause vomiting, diarrhea, and depression.', ['Leaves', 'Buds', 'Flowers'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.bird: _toxic(PetType.bird, 'Buds and leaves can cause digestive distress.', ['Buds', 'Leaves'], [CommonSymptoms.diarrhea, CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'poinsettia',
    commonName: 'Poinsettia',
    scientificName: 'Euphorbia pulcherrima',
    description: 'Festive potted plant with red bracts; mildly irritating rather than deadly.',
    toxicityByPet: {
      PetType.dog: _caution(PetType.dog, 'Milky sap causes mild mouth and stomach irritation.', ['Sap', 'Leaves'], [CommonSymptoms.oralIrritation, CommonSymptoms.drooling, CommonSymptoms.vomiting]),
      PetType.cat: _caution(PetType.cat, 'Mildly irritating to the mouth and stomach.', ['Sap', 'Leaves'], [CommonSymptoms.oralIrritation, CommonSymptoms.drooling, CommonSymptoms.vomiting]),
      PetType.bird: _caution(PetType.bird, 'Sap can irritate the beak and crop.', ['Sap', 'Leaves'], [CommonSymptoms.oralIrritation, CommonSymptoms.appetiteLoss]),
    },
  ),
  Plant(
    id: 'wisteria',
    commonName: 'Wisteria',
    scientificName: 'Wisteria sinensis',
    description: 'Woody climbing vine with cascading purple flowers; seeds and pods are toxic.',
    toxicityByPet: {
      PetType.dog: _toxic(PetType.dog, 'Seeds and pods cause severe vomiting and diarrhea.', ['Seeds', 'Pods'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.cat: _toxic(PetType.cat, 'Seeds and pods cause gastrointestinal distress.', ['Seeds', 'Pods'], [CommonSymptoms.vomiting, CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
      PetType.bird: _toxic(PetType.bird, 'Toxic seeds and pods can cause severe GI upset.', ['Seeds', 'Pods'], [CommonSymptoms.diarrhea, CommonSymptoms.lethargy]),
    },
  ),
]);

/// Filters and ranks [plantDatabase] by common name, scientific name, or alias.
/// Supports partial, case-insensitive queries ordered by relevance:
/// exact match > starts-with match > substring match.
List<Plant> searchPlants(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return plantDatabase;

  int scorePlant(Plant plant) {
    final common = plant.commonName.toLowerCase();
    final scientific = plant.scientificName.toLowerCase();
    final aliases = plant.aliases.map((a) => a.toLowerCase()).toList();

    if (common == q) return 0;
    if (scientific == q) return 1;
    if (aliases.any((a) => a == q)) return 2;
    if (common.startsWith(q)) return 3;
    if (scientific.startsWith(q)) return 4;
    if (aliases.any((a) => a.startsWith(q))) return 5;
    if (common.contains(q)) return 6;
    if (scientific.contains(q)) return 7;
    if (aliases.any((a) => a.contains(q))) return 8;
    return -1;
  }

  final scored = <(Plant, int)>[];
  for (final plant in plantDatabase) {
    final score = scorePlant(plant);
    if (score >= 0) {
      scored.add((plant, score));
    }
  }
  scored.sort((a, b) {
    final cmp = a.$2.compareTo(b.$2);
    if (cmp != 0) return cmp;
    return a.$1.commonName.compareTo(b.$1.commonName);
  });
  return scored.map((entry) => entry.$1).toList();
}

/// Filters [plantDatabase] by [PetType] and [ToxicityLevel].
List<Plant> filterPlantsBySafety(PetType petType, ToxicityLevel level) {
  return plantDatabase.where((plant) => plant.toxicityFor(petType).level == level).toList();
}
