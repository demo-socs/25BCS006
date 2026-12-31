import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum SafetyLevel { safe, caution, toxic }

/// Tonal badge used to show plant safety status clearly at a glance.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.level,
    this.label,
  });

  final SafetyLevel level;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final (fg, bg, icon, defaultLabel) = switch (level) {
      SafetyLevel.safe => (AppColors.safe, AppColors.safeBg, Icons.check_circle_outline, 'Pet Safe'),
      SafetyLevel.caution => (AppColors.caution, AppColors.cautionBg, Icons.warning_amber_rounded, 'Caution'),
      SafetyLevel.toxic => (AppColors.toxic, AppColors.toxicBg, Icons.dangerous_outlined, 'Toxic'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(
            label ?? defaultLabel,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
