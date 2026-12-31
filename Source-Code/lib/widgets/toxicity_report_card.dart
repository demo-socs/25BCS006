import 'package:material_ui/material_ui.dart';

import '../data/toxicity_records/toxicity_record.dart';
import '../services/toxicity_checker.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';

/// Displays independent Safe, Caution, Toxic, Deadly, or Unknown toxicity results
/// for dogs, cats, and birds, including dangerous parts, verified toxic compounds,
/// possible symptoms, and appropriate warnings.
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
          ...report.all.map((record) => _SpeciesSection(record: record)),
        ],
      ),
    );
  }
}

class _SpeciesSection extends StatelessWidget {
  const _SpeciesSection({required this.record});

  final PetToxicityRecord record;

  (Color fg, Color bg, String shortLabel) _styleFor(ToxicityStatus status) => switch (status) {
        ToxicityStatus.safe => (AppColors.safe, AppColors.safeBg, 'Safe'),
        ToxicityStatus.caution => (AppColors.caution, AppColors.cautionBg, 'Caution'),
        ToxicityStatus.toxic => (AppColors.toxic, AppColors.toxicBg, 'Toxic'),
        ToxicityStatus.deadly => (AppColors.toxic, AppColors.toxicBg, 'Deadly'),
        ToxicityStatus.unknown => (const Color(0xFF455A64), const Color(0xFFECEFF1), 'Unknown'),
      };

  String _defaultWarning(ToxicityStatus status) => switch (status) {
        ToxicityStatus.safe => '',
        ToxicityStatus.caution => 'Monitor your pet closely and rinse mouth if chewed.',
        ToxicityStatus.toxic => 'Keep out of reach. Contact your veterinarian if ingested.',
        ToxicityStatus.deadly => 'EMERGENCY: Seek immediate veterinary care if exposed.',
        ToxicityStatus.unknown => 'Do not assume safe. Verify with a veterinarian before exposure.',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (fg, bg, shortLabel) = _styleFor(record.status);
    final warningText = record.warning?.trim().isNotEmpty == true
        ? record.warning!
        : _defaultWarning(record.status);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  record.petType.label,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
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
          const SizedBox(height: 4),
          Text(record.summary, style: theme.textTheme.bodySmall),
          if (record.dangerousParts.isNotEmpty) ...[
            const SizedBox(height: 6),
            _DetailLine(label: 'Dangerous parts', value: record.dangerousParts.join(', ')),
          ],
          if (record.toxicCompounds.isNotEmpty) ...[
            const SizedBox(height: 4),
            _DetailLine(label: 'Toxic compounds', value: record.toxicCompounds.join(', ')),
          ],
          if (record.symptoms.isNotEmpty) ...[
            const SizedBox(height: 4),
            _DetailLine(label: 'Possible symptoms', value: record.symptoms.join(', ')),
          ],
          if (warningText.isNotEmpty) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
              child: Text(
                warningText,
                style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            'Reference: ${record.reference}',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 11,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: Theme.of(context).textTheme.bodySmall,
        children: [
          TextSpan(text: '$label: ', style: const TextStyle(fontWeight: FontWeight.w700)),
          TextSpan(text: value),
        ],
      ),
    );
  }
}
