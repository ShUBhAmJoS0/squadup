import 'package:material_ui/material_ui.dart';
import 'package:squadup/theme/app_colors.dart';

// Simple placeholder for the dashboard tabs that are not built yet.
class ComingSoonTab extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const ComingSoonTab({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppColors.primarySoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 44, color: AppColors.primaryDark),
            ),
            const SizedBox(height: 20),
            Text(title, style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              'Coming soon',
              style: textTheme.labelMedium?.copyWith(
                color: AppColors.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
