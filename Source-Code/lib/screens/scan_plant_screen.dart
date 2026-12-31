import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';

class ScanPlantScreen extends StatelessWidget {
  const ScanPlantScreen({super.key, this.onOpenSearch});

  final VoidCallback? onOpenSearch;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Plant')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          children: [
            Container(
              height: 260,
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppTokens.radiusXl),
                border: Border.all(
                  color: colors.primary.withValues(alpha: 0.35),
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.center_focus_strong_rounded, size: 64, color: colors.primary),
                  const SizedBox(height: AppTokens.spaceMd),
                  Text('Align a leaf or flower inside the frame', style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppTokens.spaceXs),
                  Text(
                    'Camera preview will appear here on a supported device.',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceLg),
            AppPrimaryButton(
              label: 'Capture & Check Safety',
              icon: Icons.camera_alt_rounded,
              expand: true,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Plant scanner camera integration coming soon.')),
                );
              },
            ),
            const SizedBox(height: AppTokens.spaceSm),
            if (onOpenSearch != null)
              AppSecondaryButton(
                label: 'Search Plant by Name Instead',
                icon: Icons.search_rounded,
                expand: true,
                onPressed: onOpenSearch,
              ),
            const SizedBox(height: AppTokens.spaceLg),
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tips for a better scan', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: AppTokens.spaceSm),
                  Text('• Use natural daylight and avoid harsh shadows.'),
                  SizedBox(height: 4),
                  Text('• Keep one clear leaf or bloom in focus.'),
                  SizedBox(height: 4),
                  Text('• Double-check critical cases with your veterinarian.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
