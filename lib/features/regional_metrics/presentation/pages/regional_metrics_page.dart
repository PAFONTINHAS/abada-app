import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sistema_abada_capoeira/core/constants/color_constants.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/kpi_grid_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/averages_section_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/belts_chart_card_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/metrics_header_card_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/payment_methods_card_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/widgets/metrics_page_empty_state_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/controllers/regional_metrics_controller.dart';

class RegionalMetricsPage extends StatefulWidget {
  const RegionalMetricsPage({super.key});

  @override
  State<RegionalMetricsPage> createState() => _RegionalMetricsPageState();
}

class _RegionalMetricsPageState extends State<RegionalMetricsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final locationController = context.read<LocationController>();
      final regionalMetricsController = context.read<RegionalMetricsController>();
      final userState = locationController.userLocationEntity?.state;

      if (regionalMetricsController.regionalMetrics == null && userState != null) {
        await regionalMetricsController.getRegionalMetrics(userState);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Métricas Regionais',
          style: TextStyle(fontWeight: FontWeight.bold, color: ColorConstants.textPrimary),
        ),
        centerTitle: true,
        backgroundColor: ColorConstants.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: ColorConstants.indigoColor),
            onPressed: () async {
              final userState = context.read<LocationController>().userLocationEntity?.state;
              if (userState != null) {
                await context.read<RegionalMetricsController>().getRegionalMetrics(userState);
              }
            },
          ),
        ],
      ),
      body: Consumer<RegionalMetricsController>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: ColorConstants.indigoColor),
            );
          }

          final metrics = controller.regionalMetrics;
          if (metrics == null) {
            return const MetricsPageEmptyStateWidget();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MetricsHeaderCardWidget(metrics: metrics),
                const SizedBox(height: 16),
                KpiGridWidget(metrics: metrics),
                const SizedBox(height: 16),
                AveragesSectionWidget(metrics: metrics),
                const SizedBox(height: 16),
                BeltsChartCardWidget(metrics: metrics),
                const SizedBox(height: 16),
                PaymentMethodsCardWidget(metrics: metrics),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

}