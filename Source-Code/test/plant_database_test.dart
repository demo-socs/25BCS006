import 'package:flutter_test/flutter_test.dart';
import 'package:plantsafepet/data/plant_database.dart';
import 'package:plantsafepet/models/pet_model.dart';

void main() {
  group('plantDatabase', () {
    test('contains at least 40 plants', () {
      expect(plantDatabase.length, greaterThanOrEqualTo(40));
    });

    test('has unique plant ids and non-empty names', () {
      final ids = <String>{};
      for (final plant in plantDatabase) {
        expect(ids.add(plant.id), isTrue, reason: 'Duplicate id: ${plant.id}');
        expect(plant.commonName.trim(), isNotEmpty);
        expect(plant.scientificName.trim(), isNotEmpty);
      }
    });

    test('includes toxicity profiles for dog, cat, and bird on every plant', () {
      for (final plant in plantDatabase) {
        for (final petType in PetType.values) {
          final profile = plant.toxicityFor(petType);
          expect(profile.petType, petType);
          expect(profile.summary.trim(), isNotEmpty);
        }
      }
    });
  });
}
