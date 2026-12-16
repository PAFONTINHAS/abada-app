import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/metrics_totals_entity.dart';

class MetricsTotalsEntityModel extends MetricsTotalsEntity {
  MetricsTotalsEntityModel({
    required super.activeStudentsCount,
    required super.classesCount,
    required super.eventsCount,
    required super.graduatedMembersCount,
    required super.locationsCount,
    required super.professorsCount,
    required super.subscriptionsCount,
    required super.totalRevenue,
  });

  factory MetricsTotalsEntityModel.fromMap(Map<String, dynamic> map) {
    return MetricsTotalsEntityModel(
      activeStudentsCount: (map['activeStudentsCount'] as num?)?.toInt() ?? 0,
      classesCount: (map['classesCount'] as num?)?.toInt() ?? 0,
      eventsCount: (map['eventsCount'] as num?)?.toInt() ?? 0,
      graduatedMembersCount:
          (map['graduatedMembersCount'] as num?)?.toInt() ?? 0,
      locationsCount: (map['locationsCount'] as num?)?.toInt() ?? 0,
      professorsCount: (map['professorsCount'] as num?)?.toInt() ?? 0,
      subscriptionsCount: (map['subscriptionsCount'] as num?)?.toInt() ?? 0,
      totalRevenue: (map['totalRevenue'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
