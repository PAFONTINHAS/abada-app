import 'package:sistema_abada_capoeira/core/providers/bottom_navigation_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/metrics_providers.dart';

import 'membership_validation_providers.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sistema_abada_capoeira/core/providers/auth_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/class_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/event_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/splash_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/profile_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/location_providers.dart';
import 'package:sistema_abada_capoeira/core/providers/fee_exemption_providers.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';

class ProvidersInjection {
  ProvidersInjection() {
    _buildProviders();
  }

  final AuthController authController = AuthProviders.authController;
  late final List<SingleChildWidget> providers;

  void _buildProviders() {
    providers = [
      ...AuthProviders.providers,
      ...ClassProviders.providers,
      ...EventProviders.providers,
      ...SplashProviders.providers,
      ...MetricsProviders.providers,
      ...ProfileProviders.providers,
      ...LocationProviders.providers,
      ...FeeExemptionProviders.providers,
      ...BottomNavigationProviders.providers,
      ...MembershipValidationProviders.providers,
    ];
  }
}
