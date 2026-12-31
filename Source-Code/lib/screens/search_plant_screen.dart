import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/status_badge.dart';

class _PlantEntry {
  const _PlantEntry(this.name, this.scientificName, this.level, this.note);

  final String name;
  final String scientificName;
  final SafetyLevel level;
  final String note;
}

const _samplePlants = <_PlantEntry>[
  _PlantEntry('Spider Plant', 'Chlorophytum comosum', SafetyLevel.safe, 'Non-toxic to both cats and dogs.'),
  _PlantEntry('Areca Palm', 'Dypsis lutescens', SafetyLevel.safe, 'Pet-friendly indoor palm.'),
  _PlantEntry('Boston Fern', 'Nephrolepis exaltata', SafetyLevel.safe, 'Safe foliage for curious pets.'),
  _PlantEntry('Aloe Vera', 'Aloe barbadensis', SafetyLevel.caution, 'Can cause mild stomach upset if chewed.'),
  _PlantEntry('Pothos', 'Epipremnum aureum', SafetyLevel.toxic, 'Causes oral irritation and vomiting.'),
  _PlantEntry('Peace Lily', 'Spathiphyllum', SafetyLevel.toxic, 'Irritating to mouth and throat in pets.'),
  _PlantEntry('Easter Lily', 'Lilium longiflorum', SafetyLevel.toxic, 'Highly toxic to cats; seek vet care immediately.'),
];

class SearchPlantScreen extends StatefulWidget {
  const SearchPlantScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final results = _samplePlants.where((plant) {
      if (normalized.isEmpty) return true;
      return plant.name.toLowerCase().contains(normalized) ||
          plant.scientificName.toLowerCase().contains(normalized);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Plant')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          child: Column(
            children: [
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
                          return AppCard(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(plant.name, style: Theme.of(context).textTheme.titleMedium),
                                      const SizedBox(height: 2),
                                      Text(
                                        plant.scientificName,
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              fontStyle: FontStyle.italic,
                                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(plant.note, style: Theme.of(context).textTheme.bodyMedium),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppTokens.spaceSm),
                                StatusBadge(level: plant.level),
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
