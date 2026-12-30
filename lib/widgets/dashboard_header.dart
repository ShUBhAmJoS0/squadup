import 'package:material_ui/material_ui.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/logo.dart';

// Top bar of the dashboard: logo, app name, notifications and avatar.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Logo(size: 36),
        const SizedBox(width: 10),
        Text('SquadUp', style: Theme.of(context).textTheme.titleLarge),
        const Spacer(),
        IconButton(
          onPressed: () {},
          tooltip: 'Notifications',
          // Red dot on the bell to show there is something new.
          icon: Badge(
            smallSize: 8,
            backgroundColor: AppColors.error,
            child: const Icon(
              Icons.notifications_none_rounded,
              size: 26,
              color: AppColors.text,
            ),
          ),
        ),
        const SizedBox(width: 4),
        // Profile picture: the app logo for now (dummy user).
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.dark,
            border: Border.all(color: AppColors.border),
          ),
          child: ClipOval(
            child: Image.asset('Assets/image/logo.png', fit: BoxFit.cover),
          ),
        ),
      ],
    );
  }
}
