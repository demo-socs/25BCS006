import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

/// Emergency guide for suspected plant ingestion in dogs, cats, and birds.
/// Never recommends unverified home remedies.
class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Guide')),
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
                          'Suspected toxic plant ingestion?',
                          style: theme.textTheme.titleMedium?.copyWith(color: AppColors.toxic),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Contact a veterinarian or an animal poison control hotline immediately. Early professional guidance can save your pet’s life.',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Immediate Safety Steps'),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(
              step: '1',
              title: 'Separate your pet from the plant',
              detail: 'Move your pet to a safe area and gently remove any loose leaves, petals, or stems from the mouth if safe to do so.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(
              step: '2',
              title: 'Collect a sample or clear photo',
              detail: 'Save a piece of the plant (including flowers, seeds, or bulbs) or take a photo to help the veterinarian identify it accurately.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _StepCard(
              step: '3',
              title: 'Contact a veterinarian promptly',
              detail: 'Call your vet, local emergency animal hospital, or poison control right away—even if your pet looks normal at first.',
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'What NOT to Do'),
            const SizedBox(height: AppTokens.spaceSm),
            const AppCard(
              backgroundColor: AppColors.cautionBg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.block_rounded, color: AppColors.caution, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Avoid unverified home remedies',
                        style: TextStyle(color: AppColors.caution, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  SizedBox(height: AppTokens.spaceSm),
                  Text('• Do NOT induce vomiting unless explicitly instructed by a veterinarian.'),
                  SizedBox(height: 6),
                  Text('• Do NOT give milk, oils, salt water, charcoal, or any home remedies.'),
                  SizedBox(height: 6),
                  Text('• Do NOT wait for severe symptoms to appear before seeking veterinary advice.'),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Info to Share With Your Vet'),
            const SizedBox(height: AppTokens.spaceSm),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• Pet species (dog, cat, or bird), breed, age, and approximate weight'),
                  SizedBox(height: 6),
                  Text('• Plant name (common/scientific) and which part was chewed or swallowed'),
                  SizedBox(height: 6),
                  Text('• Approximate amount ingested and time since exposure'),
                  SizedBox(height: 6),
                  Text('• Any symptoms observed so far'),
                ],
              ),
            ),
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
                  Text('• Lethargy, tremors, seizures, or difficulty breathing'),
                  SizedBox(height: 6),
                  Text('• Swelling of the face, lips, tongue, or beak'),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Trusted Veterinary Resources'),
            const SizedBox(height: AppTokens.spaceSm),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ASPCA Animal Poison Control Center: (888) 426-4435 (aspca.org)'),
                  SizedBox(height: 6),
                  Text('• Pet Poison Helpline: (855) 764-7661 (petpoisonhelpline.com)'),
                  SizedBox(height: 6),
                  Text('• Merck Veterinary Manual (merckvetmanual.com)'),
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
