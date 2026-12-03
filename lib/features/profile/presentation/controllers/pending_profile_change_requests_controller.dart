import 'package:flutter/foundation.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/profile_change_request_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/usecases/decide_change_request_usecase.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/usecases/get_pending_profile_change_requests_usecase.dart';

class PendingProfileChangeRequestsController extends ChangeNotifier {
  final GetPendingProfileChangeRequestsUseCase getPendingRequestsUseCase;
  final DecideChangeRequestUseCase decideChangeRequestUseCase;

  PendingProfileChangeRequestsController({
    required this.getPendingRequestsUseCase,
    required this.decideChangeRequestUseCase,
  });

  List<ProfileChangeRequestEntity> requests = [];
  bool isLoading = false;
  String? errorMessage;
  String? actionErrorMessage;

  final Set<String> processingRequestIds = {};
  bool _disposed = false;

  Future<void> loadRequests() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await getPendingRequestsUseCase.execute();
    if (_disposed) return;

    result.fold(
      (failure) => errorMessage = failure.message,
      (loadedRequests) => requests = loadedRequests,
    );
    isLoading = false;
    notifyListeners();
  }

  Future<bool> decide({
    required ProfileChangeRequestEntity request,
    required bool approve,
  }) async {
    if (processingRequestIds.contains(request.id)) return false;

    processingRequestIds.add(request.id);
    actionErrorMessage = null;
    notifyListeners();

    try {
      final result = await decideChangeRequestUseCase.execute(
        request: request,
        approve: approve,
      );
      final success = result.fold((failure) {
        actionErrorMessage = failure.message;
        LoggingService.displayError(
          'Error deciding profile change request: ${failure.message}',
        );
        return false;
      }, (_) => true);

      if (success) {
        requests = requests.where((item) => item.id != request.id).toList();
      }
      return success;
    } catch (error) {
      actionErrorMessage = 'Não foi possível concluir a solicitação.';
      LoggingService.displayError(
        'Error deciding profile change request: $error',
      );
      return false;
    } finally {
      processingRequestIds.remove(request.id);
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
