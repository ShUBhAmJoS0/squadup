import 'package:material_ui/material_ui.dart';
import 'package:squadup/data/dashboard_data.dart';
import 'package:squadup/theme/app_colors.dart';
import 'package:squadup/widgets/app_card.dart';

// Card listing pending invites with an Accept button on every row.
class PendingInvitesCard extends StatelessWidget {
  final List<PendingInvite> invites;
  final ValueChanged<PendingInvite> onAccept;

  const PendingInvitesCard({
    super.key,
    required this.invites,
    required this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pending invites', style: textTheme.titleMedium),
          const SizedBox(height: 12),
          if (invites.isEmpty)
            Text('No pending invites right now.', style: textTheme.bodySmall)
          else
            for (int i = 0; i < invites.length; i++) ...[
              if (i > 0) const Divider(height: 20),
              _InviteRow(
                invite: invites[i],
                onAccept: () => onAccept(invites[i]),
              ),
            ],
        ],
      ),
    );
  }
}

// One invite row: squad avatar, name, details and the green Accept chip.
class _InviteRow extends StatelessWidget {
  final PendingInvite invite;
  final VoidCallback onAccept;

  const _InviteRow({required this.invite, required this.onAccept});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        // Squad avatar (icon stand-in for the squad logo).
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: invite.iconBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(invite.icon, color: invite.iconColor, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(invite.name, style: textTheme.titleSmall),
              const SizedBox(height: 2),
              Text(
                invite.details,
                style: textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: onAccept,
          style: TextButton.styleFrom(
            backgroundColor: AppColors.primarySoft,
            foregroundColor: AppColors.primaryDark,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: const Text(
            'Accept',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
