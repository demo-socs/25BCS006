import 'package:material_ui/material_ui.dart';

import '../data/toxicity_records/toxicity_record.dart';
import '../services/toxicity_checker.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';

/// Displays independent Safe, Caution, Toxic, Deadly, or Unknown status for dogs, cats, and birds.
class ToxicityReportCard extends StatelessWidget {
  const ToxicityReportCard({super.key, required this.report});

  final ToxicityCheckReport report;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Species Toxicity Check',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppTokens.spaceSm),
          ...report.all.map((record) => _SpeciesRow(record: record)),
        ],
      ),
    );
  }
}

class _SpeciesRow extends StatelessWidget {
  const _SpeciesRow({required this.record});

  final PetToxicityRecord record;

  (Color fg, Color bg, String shortLabel) _styleFor(ToxicityStatus status) => switch (status) {
        ToxicityStatus.safe => (AppColors.safe, AppColors.safeBg, 'Safe'),
        ToxicityStatus.caution => (AppColors.caution, AppColors.cautionBg, 'Caution'),
        ToxicityStatus.toxic => (AppColors.toxic, AppColors.toxicBg, 'Toxic'),
        ToxicityStatus.deadly => (AppColors.toxic, AppColors.toxicBg, 'Deadly'),
        ToxicityStatus.unknown => (const Color(0xFF455A64), const Color(0xFFECEFF1), 'Unknown'),
      };

  @override
  Widget build(BuildContext context) {
    final (fg, bg, shortLabel) = _styleFor(record.status);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            child: Text(
              record.petType.label,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: Text(
              record.summary,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(width: AppTokens.spaceSm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              shortLabel,
              style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
