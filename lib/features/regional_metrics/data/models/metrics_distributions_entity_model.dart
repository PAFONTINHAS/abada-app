import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_distributions_entity.dart';

class MetricsDistributionsEntityModel extends MetricsDistributionsEntity{

  MetricsDistributionsEntityModel({
    required super.beltDistribution,
    required super.paymentDistribution,
  });


factory MetricsDistributionsEntityModel.fromMap(Map<String, dynamic> map) {
  return MetricsDistributionsEntityModel(
    beltDistribution: Map<String, int>.from(
      (map['beltDistribution'] as Map? ?? {}).cast<String, int>(),
    ),
    paymentDistribution: Map<String, int>.from(
      (map['paymentMethodDistribution'] as Map? ?? {}).cast<String, int>(),
    ),
  );
}

}