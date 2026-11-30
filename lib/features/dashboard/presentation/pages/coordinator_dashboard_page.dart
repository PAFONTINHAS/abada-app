import 'package:flutter/material.dart';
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
            
            SectionTitleWidget(sectionTitle: "Métricas Rápidas"),
            const RapidMetricsChartWidget(),

            const EventRequestsSectionWidget(),
           

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}