import 'package:material_ui/material_ui.dart';

import '../models/pet_model.dart';
import '../providers/favorites_provider.dart';
import '../services/scan_history_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/pet_selector.dart';
import '../widgets/section_header.dart';

/// Settings screen for pet preferences, app appearance, and saved data management.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.selectedPet,
    required this.onSelectPet,
    required this.themeMode,
    required this.onThemeModeChanged,
    this.favoritesProvider,
  });

  final PetType selectedPet;
  final ValueChanged<PetType> onSelectPet;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final FavoritesProvider? favoritesProvider;

  Future<void> _clearScanHistory(BuildContext context) async {
    await ScanHistoryService().clearHistory();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Scan history cleared.')),
    );
  }

  Future<void> _clearFavorites(BuildContext context) async {
    final provider = favoritesProvider;
    if (provider == null) return;
    for (final id in provider.favoriteIds.toList()) {
      await provider.removeFavorite(id);
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Favourite plants cleared.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            const SectionHeader(
              title: 'Pet Preferences',
              subtitle: 'Default companion animal used for safety checks',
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
              title: 'Application Preferences',
              subtitle: 'Choose your preferred appearance',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            AppCard(
              child: Wrap(
                spacing: AppTokens.spaceSm,
                runSpacing: AppTokens.spaceSm,
                children: ThemeMode.values.map((mode) {
                  final label = switch (mode) {
                    ThemeMode.system => 'System',
                    ThemeMode.light => 'Light',
                    ThemeMode.dark => 'Dark',
                  };
                  return ChoiceChip(
                    label: Text(label),
                    selected: themeMode == mode,
                    onSelected: (_) => onThemeModeChanged(mode),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(
              title: 'Saved Data Management',
              subtitle: 'Manage data stored locally on this device',
            ),
            const SizedBox(height: AppTokens.spaceSm),
            AppCard(
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.history_rounded),
                    title: const Text('Clear scan history'),
                    subtitle: const Text('Removes all saved previous plant scans'),
                    trailing: const Icon(Icons.delete_outline_rounded, color: AppColors.toxic),
                    onTap: () => _clearScanHistory(context),
                  ),
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.favorite_border_rounded),
                    title: const Text('Clear favourite plants'),
                    subtitle: const Text('Removes all plants saved to favourites'),
                    trailing: const Icon(Icons.delete_outline_rounded, color: AppColors.toxic),
                    onTap: favoritesProvider == null ? null : () => _clearFavorites(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            const SectionHeader(title: 'About'),
            const SizedBox(height: AppTokens.spaceSm),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PlantSafePet v1.0.0', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: 4),
                  Text('Educational pet plant safety reference for dogs, cats, and birds. Always consult a veterinarian in an emergency.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
