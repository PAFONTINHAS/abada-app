import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_averages_entity.dart';

class MetricsAveragesEntityModel extends MetricsAveragesEntity{

  const MetricsAveragesEntityModel({
    required super.classesPerProfessor,
    required super.studentsPerClass,
    required super.subscriptionsPerEvent,
    required super.ticketAverage,
  });

  factory MetricsAveragesEntityModel.fromMap(Map<String, dynamic> map) {
    return MetricsAveragesEntityModel(
      classesPerProfessor: (map['classesPerProfessor'] as num?)?.toDouble() ?? 0.0,
      studentsPerClass: (map['studentsPerClass'] as num?)?.toDouble() ?? 0.0,
      subscriptionsPerEvent: (map['subscriptionsPerEvent'] as num?)?.toDouble() ?? 0.0,
      ticketAverage: (map['ticketAverage'] as num?)?.toDouble() ?? 0.0,
    );
  }
}