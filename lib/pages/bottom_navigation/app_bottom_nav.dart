import 'package:material_ui/material_ui.dart';
import 'package:squadup/theme/app_colors.dart';

// One tab of the bottom navigation bar (icon + label).
class AppNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const AppNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

// Bottom navigation bar with the 5 main tabs of the dashboard.
// The active tab is green, the other tabs are dark icons with grey labels.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<AppNavItem> items = [
    AppNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    AppNavItem(
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore,
      label: 'Find',
    ),
    AppNavItem(
      icon: Icons.groups_outlined,
      activeIcon: Icons.groups,
      label: 'Squads',
    ),
    AppNavItem(
      icon: Icons.chat_bubble_outline,
      activeIcon: Icons.chat_bubble_rounded,
      label: 'Chat',
    ),
    AppNavItem(icon: Icons.menu, activeIcon: Icons.menu, label: 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                for (int i = 0; i < items.length; i++)
                  Expanded(child: _buildItem(i, items[i])),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(int index, AppNavItem item) {
    final bool active = index == currentIndex;

    return InkWell(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            active ? item.activeIcon : item.icon,
            size: 24,
            color: active ? AppColors.green : AppColors.text,
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: active ? FontWeight.bold : FontWeight.w400,
              color: active ? AppColors.green : AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
