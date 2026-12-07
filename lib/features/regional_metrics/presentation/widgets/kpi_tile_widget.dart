import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class KpiTileWidget extends StatelessWidget {
  const KpiTileWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.subtitle,
  });

    final IconData icon;
    final String label;
    final String value;
    final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorConstants.surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ColorConstants.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: ColorConstants.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(icon, color: ColorConstants.indigoColor, size: 20),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: ColorConstants.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}