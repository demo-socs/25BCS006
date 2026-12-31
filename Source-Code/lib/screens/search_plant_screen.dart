import 'package:material_ui/material_ui.dart';

import '../data/plant_database.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/pet_selector.dart';
import '../widgets/status_badge.dart';
import 'plant_detail_screen.dart';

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
  bool _isLoading = false;
  String? _errorMessage;
  List<Plant> _results = plantDatabase;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _runSearch(String query) async {
    setState(() {
      _query = query;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await Future<void>.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      final matches = searchPlants(query);
      setState(() {
        _results = matches;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not search plants right now. Please try again.';
      });
    }
  }

  void _clearSearch() {
    _controller.clear();
    _runSearch('');
  }

  SafetyLevel _mapLevel(ToxicityLevel level) => switch (level) {
        ToxicityLevel.safe => SafetyLevel.safe,
        ToxicityLevel.caution => SafetyLevel.caution,
        ToxicityLevel.toxic => SafetyLevel.toxic,
        ToxicityLevel.deadly => SafetyLevel.toxic,
      };

  @override
  Widget build(BuildContext context) {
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
                onChanged: _runSearch,
                decoration: InputDecoration(
                  hintText: 'Search by common or scientific name...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: _clearSearch,
                        ),
                ),
              ),
              const SizedBox(height: AppTokens.spaceMd),
              Expanded(child: _buildBody(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppTokens.spaceSm),
            Text('Searching plants...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return EmptyState(
        icon: Icons.error_outline_rounded,
        title: 'Something went wrong',
        message: _errorMessage!,
        actionLabel: 'Retry',
        onAction: () => _runSearch(_query),
      );
    }

    if (_results.isEmpty) {
      return EmptyState(
        icon: Icons.search_off_rounded,
        title: 'No matching plants',
        message: 'Try another plant name, scientific name, or alias.',
        actionLabel: 'Clear search',
        onAction: _clearSearch,
      );
    }

    return ListView.separated(
      itemCount: _results.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppTokens.spaceSm),
      itemBuilder: (context, index) {
        final plant = _results[index];
        final profile = plant.toxicityFor(widget.selectedPet);
        return AppCard(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PlantDetailScreen(
                  plant: plant,
                  selectedPet: widget.selectedPet,
                ),
              ),
            );
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PlantThumbnail(imageUrl: plant.imageUrl, level: profile.level),
              const SizedBox(width: AppTokens.spaceMd),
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
                    const SizedBox(height: 8),
                    StatusBadge(
                      level: _mapLevel(profile.level),
                      label: '${widget.selectedPet.label}: ${profile.level.label}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PlantThumbnail extends StatelessWidget {
  const _PlantThumbnail({required this.imageUrl, required this.level});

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
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      ),
      child: Icon(Icons.local_florist_rounded, color: accent, size: 28),
    );

    if (imageUrl == null || imageUrl!.trim().isEmpty) {
      return placeholder;
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
      child: Image.network(
        imageUrl!,
        width: 60,
        height: 60,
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
