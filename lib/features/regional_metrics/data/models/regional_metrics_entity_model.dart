import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/date_controller.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/models/metrics_totals_entity_model.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/models/metrics_distributions_entity_model.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/models/metrics_averages_entity_model.dart';

class RegionalMetricEntityModel extends RegionalMetricsEntity{

  RegionalMetricEntityModel({
    required super.averages,
    required super.distributions,
    required super.totals,
    required super.updatedAt,
  });

  factory RegionalMetricEntityModel.fromSnapshot(DocumentSnapshot doc){

    final data = doc.data() as Map<String, dynamic>;

    final distributions = MetricsDistributionsEntityModel.fromMap(data['distributions']);
    final totals = MetricsTotalsEntityModel.fromMap(data['totals']);
    final averages = MetricsAveragesEntityModel.fromMap(data['averages'] ?? {});
    final updatedAt = DateController.toDate(data['updatedAt']);

    return RegionalMetricEntityModel(
      averages: averages,
      distributions: distributions,
      totals: totals,
      updatedAt: updatedAt ?? DateTime.now(),
    );

  }

}