import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/belts_bar_chart.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';

class BeltsChartCardWidget extends StatelessWidget {
  const BeltsChartCardWidget({super.key, required this.metrics});

  final RegionalMetricsEntity metrics;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorConstants.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorConstants.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Distribuição de Graduações (Cordas)',
            style: TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Quantidade de alunos ativos mapeados por graduação',
            style: TextStyle(color: ColorConstants.textSecondary, fontSize: 11),
          ),
          const SizedBox(height: 20),
          BeltsBarChart(
            beltDistribution: metrics.distributions.beltDistribution,
          ),
        ],
      ),
    );
  }
}
