import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/router/route_controller.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/controllers/regional_metrics_controller.dart';
import 'package:sistema_abada_capoeira/shared/appBar/custom_app_bar_widget.dart';
import 'package:sistema_abada_capoeira/shared/body/standard_scaffold_body_widget.dart';
import 'package:sistema_abada_capoeira/shared/section_widgets/section_title_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/rapid_metrics_chart_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/event_requests_section_widget.dart';
import 'package:sistema_abada_capoeira/features/dashboard/presentation/widgets/regional_metric_summary_card_list_widget.dart';

class CoordinatorDashboardPage extends StatelessWidget {
  const CoordinatorDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    final metricsController = context.read<RegionalMetricsController>();

    final regionalMetrics = metricsController.regionalMetrics;

    return Scaffold(
      appBar: CustomAppBarWidget(
        pageTitle: "Início",
        onNotificationTap: (){} ,
      ),

      body: StandardScaffoldBodyWidget(
        child: Column(
          children: [
            SectionTitleWidget(sectionTitle: "Resumo da região"),
            const RegionalMetricSummaryCardListWidget(),


            Selector<RegionalMetricsController, RegionalMetricsEntity?>(
              selector: (_, controller) => controller.regionalMetrics,
              builder: (context, metrics, child) {
                if (metrics == null) return SizedBox.shrink();

                return Column(
                  children: [
                    SectionTitleWidget(
                      sectionTitle: "Métricas Rápidas",
                      onPressed: () => RouteController.redirectToMetricsPage(
                        context: context,
                      ),
                      onPressedTitle: "Ver Métricas Regionais",
                    ),
                    BeltsBarChart(
                      beltDistribution: metrics.distributions.beltDistribution,
                    ),
                  ],
                );
              },
            ),

            const EventRequestsSectionWidget(),
           

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}