import 'package:material_ui/material_ui.dart';
import 'package:squadup/data/dashboard_data.dart';
import 'package:squadup/widgets/app_card.dart';

// Card showing the planned game sessions (title on the left, time on right).
class UpcomingSessionsCard extends StatelessWidget {
  final List<UpcomingSession> sessions;

  const UpcomingSessionsCard({super.key, required this.sessions});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Upcoming sessions', style: textTheme.titleMedium),
          const SizedBox(height: 12),
          for (int i = 0; i < sessions.length; i++) ...[
            if (i > 0) const Divider(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(sessions[i].title, style: textTheme.titleSmall),
                ),
                const SizedBox(width: 8),
                Text(sessions[i].time, style: textTheme.bodySmall),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
