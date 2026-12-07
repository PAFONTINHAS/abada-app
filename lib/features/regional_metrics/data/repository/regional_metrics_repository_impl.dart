import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/datasource/regional_metrics_remote_datasource.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/repository/regional_metrics_repository.dart';

class RegionalMetricsRepositoryImpl implements RegionalMetricsRepository{

  RegionalMetricsRepositoryImpl(this.remoteDatasource);

  final RegionalMetricsRemoteDatasource remoteDatasource;

  @override
  Future<Either<Failure, RegionalMetricsEntity>> getRegionalMetrics(String region) async{
    return await remoteDatasource.getRegionalMetrics(region);
  }
}