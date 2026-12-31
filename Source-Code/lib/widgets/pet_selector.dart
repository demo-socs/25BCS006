import 'package:material_ui/material_ui.dart';

import '../models/pet_model.dart';
import '../theme/app_theme.dart';

/// Reusable selector for choosing Dog, Cat, or Bird across the app.
class PetSelector extends StatelessWidget {
  const PetSelector({
    super.key,
    required this.selectedPet,
    required this.onChanged,
  });

  final PetType selectedPet;
  final ValueChanged<PetType> onChanged;

  IconData _iconFor(PetType type) => switch (type) {
        PetType.dog => Icons.pets_rounded,
        PetType.cat => Icons.cruelty_free_rounded,
        PetType.bird => Icons.flutter_dash_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Wrap(
      spacing: AppTokens.spaceSm,
      runSpacing: AppTokens.spaceSm,
      children: PetType.values.map((pet) {
        final isSelected = pet == selectedPet;
        return ChoiceChip(
          selected: isSelected,
          onSelected: (_) => onChanged(pet),
          avatar: Icon(
            _iconFor(pet),
            size: 18,
            color: isSelected ? colors.primary : colors.onSurfaceVariant,
          ),
          label: Text(pet.label),
          selectedColor: colors.primary.withValues(alpha: 0.16),
          labelStyle: TextStyle(
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? colors.primary : colors.onSurface,
          ),
        );
      }).toList(),
    );
  }
}
