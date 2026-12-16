import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/repository/regional_metrics_repository.dart';

class GetRegionalMetricsUsecase {

  final RegionalMetricsRepository repository;
  
  GetRegionalMetricsUsecase(this.repository);

  Future<Either<Failure, RegionalMetricsEntity>> call(String region) async{

    return await repository.getRegionalMetrics(region);
  }
}