import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pet_model.dart';

/// Persists and broadcasts the user's selected pet type across PlantSafePet.
class PetPreferenceProvider extends ChangeNotifier {
  static const String _storageKey = 'selected_pet_type';

  PetType _selectedPet = PetType.dog;
  bool _isLoaded = false;

  PetType get selectedPet => _selectedPet;
  bool get isLoaded => _isLoaded;

  /// Loads the saved [PetType] from [SharedPreferences].
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_storageKey);
    if (saved != null) {
      for (final type in PetType.values) {
        if (type.name == saved) {
          _selectedPet = type;
          break;
        }
      }
    }
    _isLoaded = true;
    notifyListeners();
  }

  /// Updates the active [PetType] and saves it locally.
  Future<void> selectPet(PetType petType) async {
    if (_selectedPet == petType) return;
    _selectedPet = petType;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, petType.name);
  }
}
