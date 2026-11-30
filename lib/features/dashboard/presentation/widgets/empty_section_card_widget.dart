import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class EmptySectionCardWidget extends StatelessWidget {
  const EmptySectionCardWidget({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorConstants.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.borderColor),
      ),
      child: Text(
        message,
        style: const TextStyle(
          fontSize: 13,
          color: ColorConstants.textSecondary,
        ),
      ),
    );
  }
}


