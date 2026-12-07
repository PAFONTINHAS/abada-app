import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/utils/region_mapper.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/entities/regional_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/usecase/get_regional_metrics_usecase.dart';

class RegionalMetricsController extends ChangeNotifier{

  final GetRegionalMetricsUsecase _getRegionalMetricsUsecase;

  RegionalMetricsController(this._getRegionalMetricsUsecase);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  RegionalMetricsEntity? _regionalMetrics;
  RegionalMetricsEntity? get regionalMetrics => _regionalMetrics;


  Future<bool> getRegionalMetrics(String userState) async{

    _isLoading = true;
    _errorMessage = null;


    final region = RegionMapper.getRegionFromState(userState);

    final result = await _getRegionalMetricsUsecase.call(region);

    final success = result.fold((failure){
      _errorMessage = failure.message;
      return false;
    }, (metrics){
      
      _regionalMetrics = metrics;
      return true;
    });


    _isLoading = false;
    notifyListeners();

    return success;
  }

}