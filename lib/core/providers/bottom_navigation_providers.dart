import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sistema_abada_capoeira/features/bottom_navigation/presentation/controller/bottom_navigation_page_controller.dart';

class BottomNavigationProviders {

  BottomNavigationProviders._();
  
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => BottomNavigationPageController()),
  ];

}