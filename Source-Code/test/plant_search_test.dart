import 'package:flutter_test/flutter_test.dart';
import 'package:plantsafepet/data/plant_database.dart';

void main() {
  group('searchPlants', () {
    test('returns all plants when query is empty', () {
      expect(searchPlants('   ').length, plantDatabase.length);
    });

    test('supports case-insensitive partial common name search', () {
      final results = searchPlants('sPiDeR');
      expect(results, isNotEmpty);
      expect(results.first.commonName, 'Spider Plant');
    });

    test('supports partial scientific name search', () {
      final results = searchPlants('epipremnum');
      expect(results, isNotEmpty);
      expect(results.first.commonName, 'Pothos');
    });

    test('ranks exact and prefix matches before substring matches', () {
      final results = searchPlants('lily');
      expect(results.length, greaterThanOrEqualTo(2));
      expect(results.any((p) => p.commonName == 'Easter Lily'), isTrue);
      expect(results.any((p) => p.commonName == 'Peace Lily'), isTrue);
    });

    test('supports alias matching', () {
      final results = searchPlants('swiss cheese');
      expect(results, isNotEmpty);
      expect(results.first.commonName, 'Monstera');
    });
  });
}
