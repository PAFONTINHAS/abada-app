import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/datasource/regional_metrics_remote_datasource.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/datasource/regional_metrics_remote_datasource_impl.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/data/repository/regional_metrics_repository_impl.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/repository/regional_metrics_repository.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/domain/usecase/get_regional_metrics_usecase.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/controllers/regional_metrics_controller.dart';

class MetricsProviders{


  MetricsProviders ._();



  static RegionalMetricsRemoteDatasource remoteDatasource = RegionalMetricsRemoteDatasourceImpl();
  static RegionalMetricsRepository repository = RegionalMetricsRepositoryImpl(remoteDatasource);

  static GetRegionalMetricsUsecase getRegionalMetricsUsecase = GetRegionalMetricsUsecase(repository);


  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => RegionalMetricsController(getRegionalMetricsUsecase))
  ];


}