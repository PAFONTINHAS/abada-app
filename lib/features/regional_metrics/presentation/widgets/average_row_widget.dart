import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class AverageRowWidget extends StatelessWidget {
  const AverageRowWidget({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  
  });

  final String label;
  final String value;
  final IconData icon;
  

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorConstants.indigoLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: ColorConstants.indigoColor, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: ColorConstants.indigoColor,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}