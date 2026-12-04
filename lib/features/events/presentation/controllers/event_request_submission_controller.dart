
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:sistema_abada_capoeira/core/requests/domain/entities/generic_request_status.dart';
import 'package:sistema_abada_capoeira/features/events/domain/entities/event_entity.dart';
import 'package:sistema_abada_capoeira/features/events/domain/usecases/create_event_request_usecase.dart';
import 'package:sistema_abada_capoeira/features/events/domain/usecases/resubmit_event_request_usecase.dart';

class EventRequestSubmissionController extends ChangeNotifier {
  final CreateEventRequestUsecase _createEventRequestUsecase;
  final ResubmitEventRequestUsecase _resubmitEventRequestUsecase;

  EventRequestSubmissionController(
    this._createEventRequestUsecase,
    this._resubmitEventRequestUsecase,
  );

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  GenericRequestStatus? _savedStatus;
  GenericRequestStatus? get savedStatus => _savedStatus;

  Future<bool> createEventRequest(
    EventEntity event,
    File? eventImage,
    List<EventEntity> events,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

      final result = await _createEventRequestUsecase.call(
        event,
        eventImage,
        events
      );

      final success = result.fold(
        (failure) {
          _errorMessage = failure.message;
          return false;
        },
        (_) => true,
      );
    
    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> resubmitEventRequest({
    required String? requestId,
    required EventEntity event,
    required File? eventImage,
  }) async {
    if (requestId == null ||
        requestId.trim().isEmpty ||
        event.eventId.trim().isEmpty) {
      _errorMessage = 'Solicitação ou evento inválido.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _resubmitEventRequestUsecase.call(
      requestId,
      event,
      eventImage,
    );

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (status) {
        _savedStatus = status;
        return true;
      },
    );

    _isLoading = false;
    notifyListeners();

    return success;
  }

  void reset() {
    _isLoading = false;
    _errorMessage = null;
    _savedStatus = null;
    notifyListeners();
  }
}
