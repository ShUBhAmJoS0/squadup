import 'package:material_ui/material_ui.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/app_card.dart';

// Small card with a label and one bold number, used in the dashboard grid.
class StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: AppColors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: textTheme.headlineMedium?.copyWith(color: valueColor),
          ),
        ],
      ),
    );
  }
}
