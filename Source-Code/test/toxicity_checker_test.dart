import 'package:flutter_test/flutter_test.dart';
import 'package:plantsafepet/data/toxicity_records/toxicity_record.dart';
import 'package:plantsafepet/services/toxicity_checker.dart';

void main() {
  const checker = ToxicityChecker();

  group('ToxicityChecker', () {
    test('checks spider_plant as safe for dogs, cats, and birds', () {
      final report = checker.checkAll('spider_plant');
      expect(report.dog.status, ToxicityStatus.safe);
      expect(report.cat.status, ToxicityStatus.safe);
      expect(report.bird.status, ToxicityStatus.safe);
    });

    test('checks easter_lily independently per species', () {
      final report = checker.checkAll('easter_lily');
      expect(report.cat.status, ToxicityStatus.deadly);
      expect(report.dog.status, ToxicityStatus.unknown);
      expect(report.bird.status, ToxicityStatus.unknown);
      expect(report.dog.status.isVerifiedSafe, isFalse);
      expect(report.bird.status.isVerifiedSafe, isFalse);
    });

    test('never assumes unknown plant means safe', () {
      final report = checker.checkAll('unlisted_mystery_plant');
      expect(report.dog.status, ToxicityStatus.unknown);
      expect(report.cat.status, ToxicityStatus.unknown);
      expect(report.bird.status, ToxicityStatus.unknown);
      expect(report.dog.status.requiresCaution, isTrue);
      expect(report.cat.status.requiresCaution, isTrue);
      expect(report.bird.status.requiresCaution, isTrue);
    });
  });
}
