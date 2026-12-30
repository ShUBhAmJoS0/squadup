import 'package:material_ui/material_ui.dart';
import 'package:squadup/data/dashboard_data.dart';
import 'package:squadup/pages/bottom_navigation/app_bottom_nav.dart';
import 'package:squadup/pages/bottom_navigation/coming_soon_tab.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/dashboard_header.dart';
import 'package:squadup/widgets/dashboard_search_row.dart';
import 'package:squadup/widgets/pending_invites_card.dart';
import 'package:squadup/widgets/recommended_squad_card.dart';
import 'package:squadup/widgets/stat_card.dart';
import 'package:squadup/widgets/upcoming_sessions_card.dart';

// The main page after login: a home tab with dummy data and a bottom
// navigation bar with 5 tabs (Home, Find, Squads, Chat, More).
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Which bottom navigation tab is selected.
  int currentIndex = 0;

  // These numbers change when the user accepts an invite.
  int squadsJoined = DashboardData.squadsJoined;
  late final List<PendingInvite> pendingInvites = List.of(
    DashboardData.pendingInvites,
  );

  // Accept an invite: join the squad and remove the invite from the list.
  void acceptInvite(PendingInvite invite) {
    setState(() {
      pendingInvites.remove(invite);
      squadsJoined++;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('You joined ${invite.name}')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        // IndexedStack keeps the state of every tab while switching.
        child: IndexedStack(
          index: currentIndex,
          children: [
            _HomeTab(
              squadsJoined: squadsJoined,
              pendingInvites: pendingInvites,
              onAcceptInvite: acceptInvite,
              onFindSquad: () {
                setState(() {
                  currentIndex = 1;
                });
              },
            ),
            const ComingSoonTab(
              icon: Icons.explore_outlined,
              title: 'Find players',
              message: 'Search players and open squads here soon.',
            ),
            const ComingSoonTab(
              icon: Icons.groups_outlined,
              title: 'Your squads',
              message: 'Your squads will show up here.',
            ),
            const ComingSoonTab(
              icon: Icons.chat_bubble_outline,
              title: 'Squad chat',
              message: 'Squad chats are on the way.',
            ),
            const ComingSoonTab(
              icon: Icons.menu,
              title: 'More options',
              message: 'Settings and profile live here.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}

// The Home tab: header, search, 2 x 2 stats and the three summary cards.
class _HomeTab extends StatelessWidget {
  final int squadsJoined;
  final List<PendingInvite> pendingInvites;
  final ValueChanged<PendingInvite> onAcceptInvite;
  final VoidCallback onFindSquad;

  const _HomeTab({
    required this.squadsJoined,
    required this.pendingInvites,
    required this.onAcceptInvite,
    required this.onFindSquad,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DashboardHeader(),
          const SizedBox(height: 18),
          DashboardSearchRow(onFindSquad: onFindSquad),
          const SizedBox(height: 18),

          // 2 x 2 grid of the main numbers.
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Squads joined',
                  value: '$squadsJoined',
                  valueColor: AppColors.text,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  label: 'Online friends',
                  value: '${DashboardData.onlineFriends}',
                  valueColor: AppColors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  label: 'Open invites',
                  value: '${pendingInvites.length}',
                  valueColor: AppColors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  label: 'Reputation',
                  value: DashboardData.reputation.toStringAsFixed(1),
                  valueColor: AppColors.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          const RecommendedSquadCard(squads: DashboardData.recommendedSquads),
          const SizedBox(height: 16),
          PendingInvitesCard(invites: pendingInvites, onAccept: onAcceptInvite),
          const SizedBox(height: 16),
          const UpcomingSessionsCard(sessions: DashboardData.upcomingSessions),
        ],
      ),
    );
  }
}
