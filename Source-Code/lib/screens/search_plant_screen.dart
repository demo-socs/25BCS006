import 'package:material_ui/material_ui.dart';

import '../data/plant_database.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/pet_selector.dart';
import '../widgets/status_badge.dart';

class SearchPlantScreen extends StatefulWidget {
  const SearchPlantScreen({
    super.key,
    required this.selectedPet,
    required this.onSelectPet,
  });

  final PetType selectedPet;
  final ValueChanged<PetType> onSelectPet;

  @override
  State<SearchPlantScreen> createState() => _SearchPlantScreenState();
}

class _SearchPlantScreenState extends State<SearchPlantScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  SafetyLevel _mapLevel(ToxicityLevel level) => switch (level) {
        ToxicityLevel.safe => SafetyLevel.safe,
        ToxicityLevel.caution => SafetyLevel.caution,
        ToxicityLevel.toxic => SafetyLevel.toxic,
        ToxicityLevel.deadly => SafetyLevel.toxic,
      };

  @override
  Widget build(BuildContext context) {
    final results = searchPlants(_query);

    return Scaffold(
      appBar: AppBar(title: Text('Search Plants (${widget.selectedPet.label})')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PetSelector(
                selectedPet: widget.selectedPet,
                onChanged: widget.onSelectPet,
              ),
              const SizedBox(height: AppTokens.spaceSm),
              TextField(
                controller: _controller,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search by common or scientific name...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Expanded(
                child: results.isEmpty
                    ? EmptyState(
                        icon: Icons.search_off_rounded,
                        title: 'No matching plants',
                        message: 'Try another plant name or scientific name.',
                        actionLabel: 'Clear search',
                        onAction: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : ListView.separated(
                        itemCount: results.length,
                        separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spaceSm),
                        itemBuilder: (context, index) {
                          final plant = results[index];
                          final profile = plant.toxicityFor(widget.selectedPet);
                          return AppCard(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(plant.commonName, style: Theme.of(context).textTheme.titleMedium),
                                      const SizedBox(height: 2),
                                      Text(
                                        plant.scientificName,
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              fontStyle: FontStyle.italic,
                                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(profile.summary, style: Theme.of(context).textTheme.bodyMedium),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppTokens.spaceSm),
                                StatusBadge(
                                  level: _mapLevel(profile.level),
                                  label: profile.level.label,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
