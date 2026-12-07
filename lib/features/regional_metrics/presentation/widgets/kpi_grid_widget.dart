import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/kpi_tile_widget.dart';

class KpiGridWidget extends StatelessWidget {
  const KpiGridWidget({super.key, required this.metrics});

  final RegionalMetricsEntity metrics;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        KpiTileWidget(
          icon: Icons.people_alt_rounded,
          label: 'Alunos Ativos',
          value: metrics.totals.activeStudentsCount.toString(),
          subtitle: '${metrics.totals.graduatedMembersCount} Graduados',
        ),
        KpiTileWidget(
          icon: Icons.school_rounded,
          label: 'Professores',
          value: metrics.totals.professorsCount.toString(),
          subtitle: '${metrics.totals.classesCount} Turmas ativas',
        ),
        KpiTileWidget(
          icon: Icons.location_on_rounded,
          label: 'Unidades',
          value: metrics.totals.locationsCount.toString(),
          subtitle: 'Locais cadastrados',
        ),
        KpiTileWidget(
          icon: Icons.event_available_rounded,
          label: 'Inscrições',
          value: metrics.totals.subscriptionsCount.toString(),
          subtitle: '${metrics.totals.eventsCount} Eventos realizados',
        ),
      ],
    );
  }
}