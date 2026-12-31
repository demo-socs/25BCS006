import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../screens/plant_detail_screen.dart';
import '../services/safe_plant_recommender.dart';
import '../theme/app_theme.dart';
import 'app_card.dart';
import 'section_header.dart';
import 'status_badge.dart';

/// Displays verified pet-safe plant recommendations for the active [selectedPet].
class SafeRecommendationsSection extends StatelessWidget {
  const SafeRecommendationsSection({
    super.key,
    required this.selectedPet,
    this.limit = 6,
  });

  final PetType selectedPet;
  final int limit;

  @override
  Widget build(BuildContext context) {
    final safePlants = getPetSafeRecommendations(selectedPet, limit: limit);
    if (safePlants.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Pet-Safe Picks for ${selectedPet.label}s',
          subtitle: 'Verified non-toxic plants only',
        ),
        const SizedBox(height: AppTokens.spaceSm),
        ...safePlants.map(
          (plant) => Padding(
            padding: const EdgeInsets.only(bottom: AppTokens.spaceSm),
            child: AppCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => PlantDetailScreen(
                      plant: plant,
                      selectedPet: selectedPet,
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.safeBg,
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    ),
                    child: const Icon(Icons.verified_rounded, color: AppColors.safe, size: 22),
                  ),
                  const SizedBox(width: AppTokens.spaceMd),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(plant.commonName, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        Text(
                          plant.scientificName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  StatusBadge(
                    level: SafetyLevel.safe,
                    label: '${selectedPet.label} Safe',
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
