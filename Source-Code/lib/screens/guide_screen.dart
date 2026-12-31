import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';

/// Pet and plant safety educational guide for dogs, cats, and birds.
class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Guide')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            const SectionHeader(
              title: 'Plant Safety Basics',
              subtitle: 'Practical habits to keep curious pets safe',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.height_rounded,
              title: 'Keep toxic plants out of reach',
              body: 'Place caution or toxic plants in hanging planters or closed rooms. Remember cats can jump onto high shelves and fallen leaves can reach the floor.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.label_outline_rounded,
              title: 'Verify scientific names',
              body: 'Common names are often reused for unrelated species. Always confirm the scientific (botanical) name before bringing a new plant home.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.water_drop_outlined,
              title: 'Watch fertilizers & soil additives',
              body: 'Even non-toxic plants can become hazardous if soil contains chemical fertilizers, pesticides, cocoa mulch, or systemic insecticides.',
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Species-Specific Risks'),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.pets_rounded,
              title: 'Dogs',
              body: 'Dogs frequently dig up bulbs (tulips, daffodils) and chew outdoor shrubs like sago palm and oleander.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.cruelty_free_rounded,
              title: 'Cats',
              body: 'True lilies (Lilium and Hemerocallis species) are extremely deadly to cats — even grooming small amounts of pollen can cause acute kidney failure.',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            const _TipCard(
              icon: Icons.flutter_dash_rounded,
              title: 'Birds',
              body: 'Birds have very sensitive digestive and respiratory systems. Never assume a dog- or cat-safe plant is automatically safe for pet birds.',
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'Important Disclaimer'),
            const SizedBox(height: AppTokens.spaceSm),
            AppCard(
              child: Text(
                'PlantSafePet is an educational reference and does not replace professional veterinary advice. '
                'If you are ever unsure about a plant, treat it as unknown and consult a veterinarian or animal poison control center.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
            ),
            child: Icon(icon, color: colors.primary, size: 22),
          ),
          const SizedBox(width: AppTokens.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(body, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
