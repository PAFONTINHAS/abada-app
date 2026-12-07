import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sistema_abada_capoeira/core/constants/app_spacing.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/utils/app_message_handler.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/event_requests_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/controllers/regional_metrics_controller.dart';
import 'package:sistema_abada_capoeira/features/splash_screen/presentation/controllers/data_loading_controller.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_validation_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/pending_profile_change_requests_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _prepareUserApp();
    });
  }

  Future<void> _prepareUserApp() async {
    final AuthController authController = context.read<AuthController>();
    final ClassController classController = context.read<ClassController>();
    final EventsController eventsController = context.read<EventsController>();
    final ProfileController profileController = context.read<ProfileController>();
    final LocationController locationController = context.read<LocationController>();
    final DataLoadingController dataLoadingController = context.read<DataLoadingController>();
    final EventRequestsController eventRequestsController = context.read<EventRequestsController>();
    final RegionalMetricsController regionalMetricsController = context.read<RegionalMetricsController>();
    final UserEventSubscriptionController eventSubscriptionController = context.read<UserEventSubscriptionController>();
    final MembershipValidationController membershipValidationController = context.read<MembershipValidationController>();
    final PendingProfileChangeRequestsController pendingProfileChangeRequestsController = context.read<PendingProfileChangeRequestsController>();

    final User? user = authController.user;

    if (user == null) {
      throw Exception("Usuário não autenticado");
    }

    LoggingService.displayEntityId("Id do usuário: ${user.uid}");

    try {


      classController.cleanController();
      eventRequestsController.cleanController();

      await dataLoadingController.fetchUserData(
        authController,
        profileController,
      );

      final userRole = profileController.userProfile.role;

      if(!userRole.isUnvalidatedUser) {
        dataLoadingController.fetchUserLocation(locationController, regionalMetricsController, userRole);
      }
      
      await dataLoadingController.fetchAttendedClasses(
        classController,
        profileController,
      );



      await Future.wait([
        dataLoadingController.fetchEvents(
          eventsController,
          eventSubscriptionController,
          user.uid,
        ),
        if (userRole != UserRole.student)
          dataLoadingController.fetchLecturedClasses(
            classController,
            profileController,
          ),
        if (userRole != UserRole.student)
          dataLoadingController.fetchClassEntryRequests(
            membershipValidationController,
            profileController,
          ),
        if (userRole == UserRole.professor || userRole == UserRole.coordinator)
          dataLoadingController.fetchPendingProfileChangeRequests(
            pendingProfileChangeRequestsController,
          ),
        if (userRole == UserRole.coordinator)
          dataLoadingController.fetchEventCreationRequests(
            eventRequestsController,
          ),

      ]);



      if (userRole == UserRole.unknown) {
        throw Exception("Papel de Usuário não reconhecido");
      }

      await dataLoadingController.finishSplash(authController, userRole);
    } catch (error, stack) {
      LoggingService.displayError(
        "Erro na inicialização do dispositivo. Saindo da conta...",
        error: error,
        stack: stack,
      );

      if (mounted) {
        AppMessageHandler.showError(
          context,
          "Erro na inicialização do dispositivo. Saindo da conta...",
        );
      }

      await authController.logoutUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: AppSpacing.horizontal16,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppSpacing.gapV40,

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },

                child: Selector<DataLoadingController, String>(
                  selector: (_, controller) => controller.progressText,
                  builder: (context, value, child) {
                    return Text(
                      value,
                      key: ValueKey<String>(value),
                      textAlign: TextAlign.center,
                    );
                  },
                ),
              ),

              AppSpacing.gapV24,

              Selector<DataLoadingController, double>(
                selector: (_, controller) => controller.progress,
                builder: (context, value, child) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: value,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.green,
                      ),
                      minHeight: 10,
                    ),
                  );
                },
              ),

              AppSpacing.gapV16,

              Selector<DataLoadingController, double>(
                selector: (_, controller) => controller.progress,
                builder: (context, value, child) {
                  return Text("${(value * 100).toInt()}%");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
