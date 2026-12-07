import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_request_entry_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/create_class_entry_request_usecase.dart';

class ClassEntryController extends ChangeNotifier{

  final CreateClassEntryRequestUsecase _createClassEntryRequestUsecase;

  ClassEntryController(this._createClassEntryRequestUsecase);

  TextEditingController migrationReason = TextEditingController();

  void cleanController(){
    migrationReason.clear();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;



  Future<bool> createEntryRequest(
    ClassRequestEntryEntity classRequestEntryEntity,
    UserProfileEntity user,
  ) async {

    final result = await _createClassEntryRequestUsecase.call(classRequestEntryEntity, user);

    return result.fold((failure){
      _errorMessage = failure.message;

      return false;
    }, (_){

      return true;

    });
  }
}