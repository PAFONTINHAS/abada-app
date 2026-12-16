import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/exception_handler.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/datasource/regional_metrics_remote_datasource.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/models/regional_metrics_entity_model.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';

class RegionalMetricsRemoteDatasourceImpl implements RegionalMetricsRemoteDatasource{

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failure, RegionalMetricsEntity>> getRegionalMetrics(String region) async{

    try{

      if(region == "Centro-Oeste") region = "centro_oeste";

      final doc = await _firestore.collection("regional_metrics").doc(region.toLowerCase()).get();

      final model = RegionalMetricEntityModel.fromSnapshot(doc);

      return Right(model);

    }catch(exception){
      return ExceptionHandler.handleException(exception: exception, contextMessage: "getRegionalMetrics");
    }
  } 

}