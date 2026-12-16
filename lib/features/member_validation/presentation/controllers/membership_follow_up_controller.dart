import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/usecases/get_request_by_user_id_usecase.dart';

class MembershipFollowUpController extends ChangeNotifier{

  final GetRequestByUserIdUsecase _getRequestByUserIdUsecase;

  MembershipFollowUpController(this._getRequestByUserIdUsecase);


  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  MembershipRequest? _currentMembershiptRequest;
  MembershipRequest? get currentMembershiptRequest => _currentMembershiptRequest;

  Future<bool> getRequest(String userId) async{

    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    final result = await _getRequestByUserIdUsecase.call(userId);

    final success = result.fold((failure){
      _errorMessage = failure.message;
      return false;
    }, (request){

      _currentMembershiptRequest = request;
      return true;
    });

    _isLoading = false;

    notifyListeners();

    return success;
  }

}