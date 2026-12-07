import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';

class PaymentMethodsCardWidget extends StatelessWidget {
  const PaymentMethodsCardWidget({super.key, required this.metrics});

  final RegionalMetricsEntity metrics;

  @override
  Widget build(BuildContext context) {
    final payments = metrics.distributions.paymentDistribution;
    final total = payments.values.fold<int>(0, (sum, v) => sum + v);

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
            'Métodos de Pagamento em Eventos',
            style: TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          if (total == 0)
            const Text(
              'Sem dados de pagamentos registrados.',
              style: TextStyle(
                color: ColorConstants.textSecondary,
                fontSize: 12,
              ),
            )
          else
            ...payments.entries.map((e) {
              final percentage = (e.value / total) * 100;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          e.key.toUpperCase(),
                          style: const TextStyle(
                            color: ColorConstants.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${e.value} (${percentage.toStringAsFixed(1)}%)',
                          style: const TextStyle(
                            color: ColorConstants.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: percentage / 100,
                        backgroundColor: ColorConstants.borderColor,
                        color: ColorConstants.indigoColor,
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
        ],
      ),
    );
  }
}
