import 'package:material_ui/material_ui.dart';

import 'providers/favorites_provider.dart';
import 'providers/pet_preference_provider.dart';
import 'screens/dashboard_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/scan_plant_screen.dart';
import 'screens/search_plant_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  ThemeMode _themeMode = ThemeMode.system;
  final PetPreferenceProvider _petProvider = PetPreferenceProvider();
  final FavoritesProvider _favoritesProvider = FavoritesProvider();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _petProvider.load();
    _favoritesProvider.load();
  }

  @override
  void dispose() {
    _petProvider.dispose();
    _favoritesProvider.dispose();
    super.dispose();
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_petProvider, _favoritesProvider]),
      builder: (context, _) {
        final selectedPet = _petProvider.selectedPet;
        final destinations = <Widget>[
          DashboardScreen(
            selectedPet: selectedPet,
            onSelectPet: _petProvider.selectPet,
            onScanPlant: () => setState(() => _selectedIndex = 1),
            onSearchPlant: () => setState(() => _selectedIndex = 2),
            onEmergency: () => setState(() => _selectedIndex = 3),
          ),
          ScanPlantScreen(onOpenSearch: () => setState(() => _selectedIndex = 2)),
          SearchPlantScreen(
            selectedPet: selectedPet,
            onSelectPet: _petProvider.selectPet,
          ),
          const EmergencyScreen(),
          const GuideScreen(),
          FavoritesScreen(
            favoritesProvider: _favoritesProvider,
            selectedPet: selectedPet,
          ),
          const HistoryScreen(),
          SettingsScreen(
            selectedPet: selectedPet,
            onSelectPet: _petProvider.selectPet,
            themeMode: _themeMode,
            onThemeModeChanged: _setThemeMode,
            favoritesProvider: _favoritesProvider,
          ),
        ];

        const navItems = [
          (icon: Icons.home_outlined, selected: Icons.home_rounded, label: 'Home'),
          (icon: Icons.camera_alt_outlined, selected: Icons.camera_alt_rounded, label: 'Scan'),
          (icon: Icons.search_outlined, selected: Icons.search_rounded, label: 'Search'),
          (icon: Icons.emergency_outlined, selected: Icons.emergency_rounded, label: 'Emergency'),
          (icon: Icons.menu_book_outlined, selected: Icons.menu_book_rounded, label: 'Guide'),
          (icon: Icons.favorite_border_rounded, selected: Icons.favorite_rounded, label: 'Saved'),
          (icon: Icons.history_outlined, selected: Icons.history_rounded, label: 'History'),
          (icon: Icons.settings_outlined, selected: Icons.settings_rounded, label: 'Settings'),
        ];

        return MaterialApp(
          title: 'PlantSafePet',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeMode,
          home: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 800;
              final primaryNavCount = isWide ? navItems.length : 5;
              final barIndex = _selectedIndex < primaryNavCount ? _selectedIndex : 0;

              return Scaffold(
                body: isWide
                    ? Row(
                        children: [
                          NavigationRail(
                            selectedIndex: _selectedIndex,
                            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                            labelType: NavigationRailLabelType.all,
                            destinations: navItems
                                .map(
                                  (item) => NavigationRailDestination(
                                    icon: Icon(item.icon),
                                    selectedIcon: Icon(item.selected),
                                    label: Text(item.label),
                                  ),
                                )
                                .toList(),
                          ),
                          const VerticalDivider(width: 1),
                          Expanded(
                            child: IndexedStack(index: _selectedIndex, children: destinations),
                          ),
                        ],
                      )
                    : IndexedStack(index: _selectedIndex, children: destinations),
                bottomNavigationBar: isWide
                    ? null
                    : NavigationBar(
                        selectedIndex: barIndex,
                        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                        destinations: navItems
                            .take(5)
                            .map(
                              (item) => NavigationDestination(
                                icon: Icon(item.icon),
                                selectedIcon: Icon(item.selected),
                                label: item.label,
                              ),
                            )
                            .toList(),
                      ),
              );
            },
          ),
        );
      },
    );
  }
}
