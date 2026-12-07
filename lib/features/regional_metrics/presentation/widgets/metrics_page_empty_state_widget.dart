import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';

class MetricsPageEmptyStateWidget extends StatelessWidget {
  const MetricsPageEmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.analytics_outlined,
            size: 64,
            color: ColorConstants.textSecondary,
          ),
          SizedBox(height: 16),
          Text(
            'Nenhuma métrica regional encontrada.',
            style: TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'As métricas são atualizadas mensalmente via Cloud Function.',
            style: TextStyle(color: ColorConstants.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
