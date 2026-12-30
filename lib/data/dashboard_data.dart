import 'package:material_ui/material_ui.dart';
import 'package:squadup/theme/app_colors.dart';

// A squad the user could join, shown in "Recommended squads".
class RecommendedSquad {
  final String title;
  final String details;
  final String match;

  const RecommendedSquad({
    required this.title,
    required this.details,
    required this.match,
  });
}

// A squad that sent the user an invite, shown in "Pending invites".
class PendingInvite {
  final String name;
  final String details;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;

  const PendingInvite({
    required this.name,
    required this.details,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
  });
}

// A planned game session, shown in "Upcoming sessions".
class UpcomingSession {
  final String title;
  final String time;

  const UpcomingSession({required this.title, required this.time});
}

// Dummy data shown on the dashboard until the backend is ready.
class DashboardData {
  static const int squadsJoined = 4;
  static const int onlineFriends = 9;
  static const double reputation = 4.8;

  static const List<RecommendedSquad> recommendedSquads = [
    RecommendedSquad(
      title: 'Valorant · Immortal push',
      details: '4/5 · needs Controller',
      match: '92% match',
    ),
    RecommendedSquad(
      title: 'Apex ranked grind',
      details: '2/3 · mic required',
      match: '88% match',
    ),
  ];

  static const List<PendingInvite> pendingInvites = [
    PendingInvite(
      name: 'NightOwls',
      details: 'Valorant · from Suman_T',
      icon: Icons.sports_esports_rounded,
      iconBackground: AppColors.dark,
      iconColor: Colors.white,
    ),
    PendingInvite(
      name: 'Dota stack',
      details: 'from Bikash.R',
      icon: Icons.local_fire_department_rounded,
      iconBackground: AppColors.error,
      iconColor: Colors.white,
    ),
  ];

  static const List<UpcomingSession> upcomingSessions = [
    UpcomingSession(
      title: 'Ranked 5-stack · Valorant',
      time: 'Today · 8:00 PM',
    ),
  ];
}
