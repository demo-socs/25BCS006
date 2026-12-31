import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Reusable rounded card with PlantSafePet nature-inspired styling.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppTokens.spaceMd),
    this.onTap,
    this.backgroundColor,
    this.borderRadius = AppTokens.radiusLg,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      side: BorderSide(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.borderDark
            : AppColors.borderLight,
      ),
    );

    return Card(
      color: backgroundColor ?? Theme.of(context).colorScheme.surface,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? Padding(padding: padding, child: child)
          : InkWell(
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
    );
  }
}
