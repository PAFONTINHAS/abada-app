import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class SubscriptionPreviewTileWidget extends StatelessWidget {
  const SubscriptionPreviewTileWidget({
    super.key,
    required this.eventName,
    required this.locationText,
    required this.onTap,
  });

  final String eventName;
  final String locationText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.borderColor),
      ),
      child: ListTile(
        onTap: onTap,
        dense: true,
        leading: const Icon(
          Icons.confirmation_number_outlined,
          color: ColorConstants.indigoColor,
        ),
        title: Text(
          eventName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: ColorConstants.textPrimary,
          ),
        ),
        subtitle: Text(
          locationText,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            color: ColorConstants.textSecondary,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: ColorConstants.textSecondary,
        ),
      ),
    );
  }
}
