import 'package:material_ui/material_ui.dart';

import '../data/plant_database.dart';
import '../models/models.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/status_badge.dart';
import 'plant_detail_screen.dart';

/// Displays all plants saved to favourites with remove and detail actions.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    super.key,
    required this.favoritesProvider,
    required this.selectedPet,
  });

  final FavoritesProvider favoritesProvider;
  final PetType selectedPet;

  SafetyLevel _mapLevel(ToxicityLevel level) => switch (level) {
        ToxicityLevel.safe => SafetyLevel.safe,
        ToxicityLevel.caution => SafetyLevel.caution,
        ToxicityLevel.toxic => SafetyLevel.toxic,
        ToxicityLevel.deadly => SafetyLevel.toxic,
      };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritesProvider,
      builder: (context, _) {
        final favoritePlants = plantDatabase
            .where((plant) => favoritesProvider.isFavorite(plant.id))
            .toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Favourite Plants')),
          body: SafeArea(
            child: favoritePlants.isEmpty
                ? const EmptyState(
                    icon: Icons.favorite_border_rounded,
                    title: 'No favourite plants yet',
                    message: 'Save plants you want to check quickly and they will appear here.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    itemCount: favoritePlants.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spaceSm),
                    itemBuilder: (context, index) {
                      final plant = favoritePlants[index];
                      final profile = plant.toxicityFor(selectedPet);

                      return AppCard(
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
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(plant.commonName, style: Theme.of(context).textTheme.titleMedium),
                                  Text(
                                    plant.scientificName,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                          fontStyle: FontStyle.italic,
                                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                  const SizedBox(height: 6),
                                  StatusBadge(
                                    level: _mapLevel(profile.level),
                                    label: '${selectedPet.label}: ${profile.level.label}',
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.favorite_rounded, color: AppColors.toxic),
                              tooltip: 'Remove from favourites',
                              onPressed: () => favoritesProvider.removeFavorite(plant.id),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}
