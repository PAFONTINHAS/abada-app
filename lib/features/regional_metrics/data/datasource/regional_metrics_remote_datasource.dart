import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';

abstract class RegionalMetricsRemoteDatasource{


  Future<Either<Failure, RegionalMetricsEntity>> getRegionalMetrics(String region);

}