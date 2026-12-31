import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Detailed view showing a plant's image, names, description, and per-pet toxicity & symptoms.
class PlantDetailScreen extends StatelessWidget {
  const PlantDetailScreen({
    super.key,
    required this.plant,
    required this.selectedPet,
  });

  final Plant plant;
  final PetType selectedPet;

  SafetyLevel _mapLevel(ToxicityLevel level) => switch (level) {
        ToxicityLevel.safe => SafetyLevel.safe,
        ToxicityLevel.caution => SafetyLevel.caution,
        ToxicityLevel.toxic => SafetyLevel.toxic,
        ToxicityLevel.deadly => SafetyLevel.toxic,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final activeProfile = plant.toxicityFor(selectedPet);

    return Scaffold(
      appBar: AppBar(title: Text(plant.commonName)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            _HeroImage(imageUrl: plant.imageUrl, level: activeProfile.level),
            const SizedBox(height: AppTokens.spaceMd),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(plant.commonName, style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 4),
                      Text(
                        plant.scientificName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  level: _mapLevel(activeProfile.level),
                  label: '${selectedPet.label}: ${activeProfile.level.label}',
                ),
              ],
            ),
            if (plant.aliases.isNotEmpty) ...[
              const SizedBox(height: AppTokens.spaceSm),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: plant.aliases.map((alias) => Chip(label: Text(alias))).toList(),
              ),
            ],
            if (plant.description != null && plant.description!.trim().isNotEmpty) ...[
              const SizedBox(height: AppTokens.spaceLg),
              const SectionHeader(title: 'Description'),
              const SizedBox(height: AppTokens.spaceSm),
              AppCard(child: Text(plant.description!, style: theme.textTheme.bodyLarge)),
            ],
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(
              title: 'Toxicity by Pet Species',
              subtitle: 'Independent safety profile for dogs, cats, and birds',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            ...PetType.values.map((petType) {
              final profile = plant.toxicityFor(petType);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppTokens.spaceSm),
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              petType.label,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          StatusBadge(
                            level: _mapLevel(profile.level),
                            label: profile.level.label,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(profile.summary, style: theme.textTheme.bodyMedium),
                      if (profile.toxicParts.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Dangerous parts: ${profile.toxicParts.join(', ')}',
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ],
                      if (profile.symptoms.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Possible symptoms:',
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        ...profile.symptoms.map(
                          (symptom) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              '• ${symptom.name} (${symptom.severity.label}): ${symptom.description}',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                      if (profile.firstAidAdvice != null && profile.firstAidAdvice!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'First aid: ${profile.firstAidAdvice!}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.imageUrl, required this.level});

  final String? imageUrl;
  final ToxicityLevel level;

  Color _accentFor(ToxicityLevel level) => switch (level) {
        ToxicityLevel.safe => AppColors.safe,
        ToxicityLevel.caution => AppColors.caution,
        ToxicityLevel.toxic => AppColors.toxic,
        ToxicityLevel.deadly => AppColors.toxic,
      };

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(level);
    final placeholder = Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppTokens.radiusXl),
      ),
      child: Icon(Icons.local_florist_rounded, size: 72, color: accent),
    );

    if (imageUrl == null || imageUrl!.trim().isEmpty) {
      return placeholder;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTokens.radiusXl),
      child: Image.network(
        imageUrl!,
        height: 220,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return placeholder;
        },
      ),
    );
  }
}
