import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/utils/mask_formatter.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';

class MetricsHeaderCardWidget extends StatelessWidget {
  const MetricsHeaderCardWidget({super.key, required this.metrics});

  final RegionalMetricsEntity metrics;

  @override
  Widget build(BuildContext context) {
    final totalRevenueString = MaskFormatter.convertMoneyDoubleToString(
      metrics.totals.totalRevenue,
    );
    final totalRevenue = MaskFormatter.convertToReais(totalRevenueString);

    final formattedDate =
        "${metrics.updatedAt.day.toString().padLeft(2, '0')}/${metrics.updatedAt.month.toString().padLeft(2, '0')}/${metrics.updatedAt.year}";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [ColorConstants.indigoColor, ColorConstants.indigoDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.indigoColor.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Visão Geral Regional',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Atualizado em $formattedDate',
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            totalRevenue,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'Arrecadação Total em Eventos',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
