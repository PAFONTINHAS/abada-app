import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/controllers/auth_controller.dart';
import 'package:sistema_abada_capoeira/features/class/presentation/controllers/class_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/events_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/profile_controller.dart';
import 'package:sistema_abada_capoeira/features/location/presentation/controllers/location_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/event_requests_controller.dart';
import 'package:sistema_abada_capoeira/features/events/presentation/controllers/user_event_subscription_controller.dart';
import 'package:sistema_abada_capoeira/features/member_validation/presentation/controllers/membership_validation_controller.dart';
import 'package:sistema_abada_capoeira/features/profile/presentation/controllers/pending_profile_change_requests_controller.dart';
import 'package:sistema_abada_capoeira/features/regional_metrics/presentation/controllers/regional_metrics_controller.dart';

class DataLoadingController extends ChangeNotifier {
  double _progress = 0.0;
  String _progressText = "Iniciando...";

  double get progress => _progress;
  String get progressText => _progressText;

  final List<String> _loadingSteps = [
    "Verificando permissões",
    "Pegando dados do usuário",
    "Carregando turmas do usuário",
    "Finalizando Configurações",
  ];

  int _currentStepIndex = 0;

  void cleanController() {
    _progress = 0.0;
    _currentStepIndex = 0;
    _progressText = "Iniciando...";
  }

  void nextStep() {
    if (_currentStepIndex < _loadingSteps.length) {
      _progressText = _loadingSteps[_currentStepIndex];

      _currentStepIndex++;

      _progress = _currentStepIndex / _loadingSteps.length;

      notifyListeners();
    }
  }

  Future<void> fetchUserData(
    AuthController authController,
    ProfileController profileController,
  ) async {
    nextStep();

    await profileController.getUserProfile(authController.user!.uid);
  }

  Future<void> fetchAttendedClasses(
    ClassController classController,
    ProfileController profileController,
  ) async {
    nextStep();

    final attendedClassesId = profileController.userProfile.attendedClasses;

    await classController.getAttendedClasses(attendedClassesId);
  }

  Future<void> fetchLecturedClasses(
    ClassController classController,
    ProfileController profileController,
  ) async {
    final lecturedClassesId = profileController.userProfile.lecturedClasses;

    await classController.getLecturedClasses(lecturedClassesId);
  }

  Future<void> fetchClassEntryRequests(
    MembershipValidationController membershipValidationController,
    ProfileController profileController,
  ) async {
    final userId = profileController.userProfile.uid;

    await membershipValidationController.loadRequests(userId);
  }

  Future<void> fetchPendingProfileChangeRequests(
    PendingProfileChangeRequestsController controller,
  ) async {
    await controller.loadRequests();
  }

  Future<void> fetchEventCreationRequests(
    EventRequestsController eventRequestsController,
  ) async {
    await eventRequestsController.getPendingRequests();
  }

  Future<void> fetchEvents(
    EventsController eventsController,
    UserEventSubscriptionController subscriptionController,
    String userId,
  ) async {
    await eventsController.getEventsAndSubscriptions(userId);

    subscriptionController.setEventSubscriptions(
      eventsController.temporarySubscriptionsList,
    );

    eventsController.clearTemporarySubscriptionsList();
  }

  Future<void> fetchUserLocation(LocationController locationController, RegionalMetricsController metricsController, UserRole role) async {
    await locationController.getUserLocation();


    if(role.isCoordinator && locationController.userLocationEntity != null){

      final userState = locationController.userLocationEntity!.state;

      if(userState != null){

        LoggingService.displayInfo("Carregando métricas do usuário");
        metricsController.getRegionalMetrics(userState);
      }
    }
  }

  Future<void> fetchRegionalMetrics(RegionalMetricsController regionalMetricsController, String userState) async{

    regionalMetricsController.getRegionalMetrics(userState);

  }

  Future<void> finishSplash(AuthController authController, UserRole userRole) async {
    nextStep();

    authController.setAuthenticatedUser(role: userRole);
  }

}
