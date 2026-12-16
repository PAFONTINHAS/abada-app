import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request_status.dart';

class RequestStatusBadge extends StatelessWidget {
  final MembershipRequestStatus status;

  const RequestStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getBadgeConfig(status);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            config.icon,
            size: 15,
            color: config.textColor,
          ),
          const SizedBox(width: 6),
          Text(
            status.portugueseName,
            style: TextStyle(
              color: config.textColor,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  _BadgeConfig _getBadgeConfig(MembershipRequestStatus status) {
    switch (status) {
      case MembershipRequestStatus.requested:
      case MembershipRequestStatus.updated:
        return _BadgeConfig(
          backgroundColor: const Color(0xFFF2EDFF),
          textColor: const Color(0xFF5424D6),
          icon: Icons.hourglass_empty,
        );
      case MembershipRequestStatus.changesRequested:
        return _BadgeConfig(
          backgroundColor: const Color(0xFFFFF3DC),
          textColor: const Color(0xFFD97706),
          icon: Icons.edit_note,
        );
      case MembershipRequestStatus.rejected:
        return _BadgeConfig(
          backgroundColor: const Color(0xFFFEE2E2),
          textColor: const Color(0xFFDC2626),
          icon: Icons.cancel_outlined,
        );
      case MembershipRequestStatus.approved:
        return _BadgeConfig(
          backgroundColor: const Color(0xFFDCFCE7),
          textColor: const Color(0xFF16A34A),
          icon: Icons.check_circle_outline,
        );
    }
  }
}

class _BadgeConfig {
  final Color backgroundColor;
  final Color textColor;
  final IconData icon;

  _BadgeConfig({
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
  });
}