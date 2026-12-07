import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_distributions_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_totals_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_averages_entity.dart';

class RegionalMetricsEntity {

  RegionalMetricsEntity({
    required this.averages,
    required this.distributions,
    required this.totals,
    required this.updatedAt,
  });

  final MetricsAveragesEntity averages;
  final MetricsDistributionsEntity distributions;
  final MetricsTotalsEntity totals;
  final DateTime updatedAt;

}