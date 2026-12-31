import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages and persists the user's favourite plant IDs locally.
class FavoritesProvider extends ChangeNotifier {
  static const String _storageKey = 'favorite_plant_ids';

  final Set<String> _favoriteIds = <String>{};
  bool _isLoaded = false;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  bool get isLoaded => _isLoaded;

  bool isFavorite(String plantId) => _favoriteIds.contains(plantId);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_storageKey) ?? const [];
    _favoriteIds
      ..clear()
      ..addAll(saved);
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, _favoriteIds.toList());
  }

  Future<void> addFavorite(String plantId) async {
    if (_favoriteIds.add(plantId)) {
      notifyListeners();
      await _persist();
    }
  }

  Future<void> removeFavorite(String plantId) async {
    if (_favoriteIds.remove(plantId)) {
      notifyListeners();
      await _persist();
    }
  }

  Future<void> toggleFavorite(String plantId) async {
    if (_favoriteIds.contains(plantId)) {
      await removeFavorite(plantId);
    } else {
      await addFavorite(plantId);
    }
  }
}
