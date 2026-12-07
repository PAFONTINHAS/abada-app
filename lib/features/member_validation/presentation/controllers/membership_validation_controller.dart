import 'package:flutter/foundation.dart';
import '../../domain/entities/membership_request.dart';
import '../../domain/usecases/reject_membership_request_usecase.dart';
import '../../domain/usecases/request_membership_changes_usecase.dart';
import '../../domain/usecases/approve_membership_request_usecase.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import '../../domain/usecases/get_professor_membership_requests_usecase.dart';

class MembershipValidationController extends ChangeNotifier {
  final GetProfessorMembershipRequestsUseCase _getProfessorRequestsUsecase;
  final ApproveMembershipRequestUseCase _approveMembershipRequestUsecase;
  final RequestMembershipChangesUseCase _requestMembershipChangesUsecase;
  final RejectMembershipRequestUsecase _rejectMembershipRequestUsecase;


  MembershipValidationController(
    this._getProfessorRequestsUsecase,
    this._approveMembershipRequestUsecase,
    this._requestMembershipChangesUsecase,
    this._rejectMembershipRequestUsecase,
  );

  List<MembershipRequest> requests = [];


  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? errorMessage;
  String? actionErrorMessage;

  bool _disposed = false;
  int _loadVersion = 0;
  final Set<String> _processingRequestIds = {};

  void cleanController(){
    _disposed = false;
    _loadVersion = 0;
    _processingRequestIds.clear();
  }
  bool isProcessingRequest(String requestId) {
    return _processingRequestIds.contains(requestId);
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  Future<void> loadRequests(String professorId) async {
    final version = ++_loadVersion;

    _isLoading = true;
    
    errorMessage = null;
    _notify();

    try {
      final result = await _getProfessorRequestsUsecase.call(professorId);

      if (_disposed || version != _loadVersion) return;

      result.fold(
        (failure) => errorMessage = failure.message,
        (loadedRequests) => requests = loadedRequests,
      );
    } catch (error) {
      if (!_disposed && version == _loadVersion) {
        errorMessage = 'Não foi possível carregar as solicitações.';
        LoggingService.displayError('Error loading requests: $error');
      }
    } finally {
      if (!_disposed && version == _loadVersion) {
        _isLoading = false;

        _notify();
      }
    }
  }

  Future<bool> _executeAction(
    String requestId,
    Future<bool> Function() action,
  ) async {
    if (_disposed) {
      return false;
    }
    if (_processingRequestIds.contains(requestId)) {
      actionErrorMessage = 'Esta solicitação já está sendo processada.';
      _notify();
      return false;
    }

    _processingRequestIds.add(requestId);
    actionErrorMessage = null;
    _notify();

    try {
      return await action();
    } catch (error) {
      actionErrorMessage = 'Não foi possível concluir a operação.';
      LoggingService.displayError('Error processing request: $error');
      return false;
    } finally {

        final updatedRequests = List.from(requests);

        updatedRequests.removeWhere((currentRequest) => currentRequest == requestId);

        requests = List.from(updatedRequests);

        notifyListeners();
    }
  }

  Future<bool> approve(MembershipRequest request, String professorId) {
    return _executeAction(request.id, () async {
      final result = await _approveMembershipRequestUsecase.call(request);

      return result.fold((failure) {
        actionErrorMessage = failure.message;
        return false;
      }, (_){

        final updatedRequests = List.from(requests);

        updatedRequests.removeWhere((currentRequest) => currentRequest == request.id);

        requests = List.from(updatedRequests);

        notifyListeners();

        return true;
      });
    });
  }

  Future<bool> requestChanges(
    String requestId,
    String changeReason,
    String professorId,
  ) {
    return _executeAction(requestId, () async {
      final result = await _requestMembershipChangesUsecase.call(
        requestId,
        changeReason,
      );

      return result.fold((failure) {
        actionErrorMessage = failure.message;
        return false;
      }, (_) => true);
    });
  }

  Future<bool> reject(
    String requestId,
    String rejectReason,
    String professorId,
  ) {
    return _executeAction(requestId, () async {
      final result = await _rejectMembershipRequestUsecase.call(
        requestId,
        rejectReason,
      );

      return result.fold((failure) {
        actionErrorMessage = failure.message;
        return false;
      }, (_) {
          final updatedRequests = List.from(requests);

        updatedRequests.removeWhere((currentRequest) => currentRequest == requestId);

        requests = List.from(updatedRequests);

        notifyListeners();
        return true;
      });
    });
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
