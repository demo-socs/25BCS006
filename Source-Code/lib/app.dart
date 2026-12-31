import 'package:material_ui/material_ui.dart';

import 'screens/dashboard_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/scan_plant_screen.dart';
import 'screens/search_plant_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onScanPlant: () => setState(() => _selectedIndex = 1),
        onSearchPlant: () => setState(() => _selectedIndex = 2),
        onEmergency: () => setState(() => _selectedIndex = 3),
      ),
      ScanPlantScreen(onOpenSearch: () => setState(() => _selectedIndex = 2)),
      const SearchPlantScreen(),
      const EmergencyScreen(),
    ];

    return MaterialApp(
      title: 'PlantSafePet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.camera_alt_outlined), selectedIcon: Icon(Icons.camera_alt_rounded), label: 'Scan'),
            NavigationDestination(icon: Icon(Icons.search_outlined), selectedIcon: Icon(Icons.search_rounded), label: 'Search'),
            NavigationDestination(icon: Icon(Icons.emergency_outlined), selectedIcon: Icon(Icons.emergency_rounded), label: 'Emergency'),
          ],
        ),
      ),
    );
  }
}
