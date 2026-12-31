import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            AppCard(
              backgroundColor: AppColors.toxicBg,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.emergency_rounded, color: AppColors.toxic, size: 32),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Suspected toxic ingestion?',
                          style: theme.textTheme.titleMedium?.copyWith(color: AppColors.toxic),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Contact your veterinarian or an animal poison control hotline immediately. Do not induce vomiting unless instructed by a vet.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Immediate Steps'),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(step: '1', title: 'Remove remaining plant', detail: 'Gently clear any leaves or stems from your pet’s mouth.'),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(step: '2', title: 'Keep a sample or photo', detail: 'Bring the plant name, photo, or sample to help the vet.'),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(step: '3', title: 'Call for guidance', detail: 'Share your pet’s weight, time of ingestion, and symptoms.'),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Warning Symptoms'),
            const SizedBox(height: AppTokens.spaceSm),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• Excessive drooling or pawing at the mouth'),
                  SizedBox(height: 6),
                  Text('• Vomiting, diarrhea, or loss of appetite'),
                  SizedBox(height: 6),
                  Text('• Lethargy, tremors, or difficulty breathing'),
                  SizedBox(height: 6),
                  Text('• Swelling of the face, lips, or tongue'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.step, required this.title, required this.detail});

  final String step;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: colors.primary.withValues(alpha: 0.14),
            child: Text(
              step,
              style: TextStyle(color: colors.primary, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: AppTokens.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(detail, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
