import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/average_row_widget.dart';

class AveragesSectionWidget extends StatelessWidget {
  const AveragesSectionWidget({super.key, required this.metrics});

  final RegionalMetricsEntity metrics;

  @override
  Widget build(BuildContext context) {
    final averages = metrics.averages;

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
            'Médias e Desempenho Operacional',
            style: TextStyle(
              color: ColorConstants.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          AverageRowWidget(
            label: 'Alunos por Turma',
            value: '${(averages.studentsPerClass).toStringAsFixed(1)} alunos',
            icon: Icons.groups_rounded,
          ),
          const Divider(height: 20, color: ColorConstants.borderColor),
          AverageRowWidget(
            label: 'Turmas por Professor',
            value: '${(averages.classesPerProfessor).toStringAsFixed(1)} turmas',
            icon: Icons.assignment_ind_rounded,
          ),
          const Divider(height: 20, color: ColorConstants.borderColor),
          AverageRowWidget(
            label: 'Inscrições por Evento',
            value: '${(averages.subscriptionsPerEvent).toStringAsFixed(1)} pessoas',
            icon: Icons.confirmation_number_rounded,
          ),
          const Divider(height: 20, color: ColorConstants.borderColor),
          AverageRowWidget(
            label: 'Ticket Médio (Eventos)',
            value: 'R\$ ${(averages.ticketAverage).toStringAsFixed(2)}',
            icon: Icons.payments_rounded,
          ),
        ],
      ),
    );
  }
}