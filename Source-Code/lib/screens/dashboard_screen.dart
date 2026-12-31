import 'package:material_ui/material_ui.dart';

import '../models/pet_model.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/pet_selector.dart';
import '../widgets/safe_recommendations_section.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.selectedPet,
    required this.onSelectPet,
    required this.onScanPlant,
    required this.onSearchPlant,
    required this.onEmergency,
  });

  final PetType selectedPet;
  final ValueChanged<PetType> onSelectPet;
  final VoidCallback onScanPlant;
  final VoidCallback onSearchPlant;
  final VoidCallback onEmergency;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 680;
          final maxWidth = isWide ? 960.0 : double.infinity;

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  isWide ? AppTokens.spaceLg : AppTokens.spaceMd,
                  AppTokens.spaceMd,
                  isWide ? AppTokens.spaceLg : AppTokens.spaceMd,
                  AppTokens.spaceLg,
                ),
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.primary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                        ),
                        child: Icon(Icons.eco_rounded, color: colors.primary, size: 26),
                      ),
                      const SizedBox(width: AppTokens.spaceSm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('PlantSafePet', style: theme.textTheme.headlineMedium),
                            Text(
                              'Keep your pets safe around every plant',
                              style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  Container(
                    padding: const EdgeInsets.all(AppTokens.spaceLg),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(AppTokens.radiusXl),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            'PET SAFETY CHECK',
                            style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.8),
                          ),
                        ),
                        const SizedBox(height: AppTokens.spaceMd),
                        const Text(
                          'Check if a plant is safe for cats & dogs',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800, height: 1.25),
                        ),
                        const SizedBox(height: AppTokens.spaceSm),
                        const Text(
                          'Scan a leaf, search by name, or get immediate emergency steps.',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  const SectionHeader(
                    title: 'Checking for',
                    subtitle: 'Saved preference used across the app',
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  AppCard(
                    child: PetSelector(
                      selectedPet: selectedPet,
                      onChanged: onSelectPet,
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceLg),
                  const SectionHeader(
                    title: 'Quick Actions',
                    subtitle: 'Choose how you want to check a plant',
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  if (isWide)
                    Row(
                      children: [
                        Expanded(
                          child: _ActionTile(
                            icon: Icons.camera_alt_rounded,
                            title: 'Scan Plant',
                            subtitle: 'Use camera to identify a plant',
                            accentColor: AppColors.primary,
                            onTap: onScanPlant,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: _ActionTile(
                            icon: Icons.search_rounded,
                            title: 'Search Plant',
                            subtitle: 'Look up common or scientific names',
                            accentColor: AppColors.secondary,
                            onTap: onSearchPlant,
                          ),
                        ),
                        const SizedBox(width: AppTokens.spaceMd),
                        Expanded(
                          child: _ActionTile(
                            icon: Icons.emergency_rounded,
                            title: 'Emergency',
                            subtitle: 'Steps for suspected ingestion',
                            accentColor: AppColors.toxic,
                            onTap: onEmergency,
                          ),
                        ),
                      ],
                    )
                  else ...[
                    _ActionTile(
                      icon: Icons.camera_alt_rounded,
                      title: 'Scan Plant',
                      subtitle: 'Use camera to identify a plant',
                      accentColor: AppColors.primary,
                      onTap: onScanPlant,
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    _ActionTile(
                      icon: Icons.search_rounded,
                      title: 'Search Plant',
                      subtitle: 'Look up common or scientific names',
                      accentColor: AppColors.secondary,
                      onTap: onSearchPlant,
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    _ActionTile(
                      icon: Icons.emergency_rounded,
                      title: 'Emergency',
                      subtitle: 'Steps for suspected ingestion',
                      accentColor: AppColors.toxic,
                      onTap: onEmergency,
                    ),
                  ],
                  const SizedBox(height: AppTokens.spaceLg),
                  SafeRecommendationsSection(selectedPet: selectedPet),
                  const SizedBox(height: AppTokens.spaceLg),
                  const SectionHeader(title: 'Safety Guide'),
                  const SizedBox(height: AppTokens.spaceSm),
                  const AppCard(
                    child: Wrap(
                      spacing: AppTokens.spaceSm,
                      runSpacing: AppTokens.spaceSm,
                      children: [
                        StatusBadge(level: SafetyLevel.safe),
                        StatusBadge(level: SafetyLevel.caution),
                        StatusBadge(level: SafetyLevel.toxic),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            ),
            child: Icon(icon, color: accentColor, size: 24),
          ),
          const SizedBox(width: AppTokens.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurfaceVariant),
        ],
      ),
    );
  }
}
