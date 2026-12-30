import 'package:material_ui/material_ui.dart';
import 'package:squadup/data/dashboard_data.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/app_card.dart';

// Card listing squads the user could join, with a match percentage chip.
class RecommendedSquadCard extends StatelessWidget {
  final List<RecommendedSquad> squads;

  const RecommendedSquadCard({super.key, required this.squads});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recommended squads', style: textTheme.titleMedium),
          const SizedBox(height: 12),
          for (int i = 0; i < squads.length; i++) ...[
            if (i > 0) const Divider(height: 24),
            _RecommendedSquadRow(squad: squads[i]),
          ],
        ],
      ),
    );
  }
}

// One squad row: title + details on the left, match chip on the right.
class _RecommendedSquadRow extends StatelessWidget {
  final RecommendedSquad squad;

  const _RecommendedSquadRow({required this.squad});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(squad.title, style: textTheme.titleSmall),
              const SizedBox(height: 2),
              Text(squad.details, style: textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.soft,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(squad.match, style: textTheme.labelSmall),
        ),
      ],
    );
  }
}
