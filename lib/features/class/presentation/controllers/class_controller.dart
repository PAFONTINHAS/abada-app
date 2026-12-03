import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_metrics_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/create_class_usecase.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/get_attended_classes_usecase.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/get_class_metrics_usecase.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/get_lectured_classes_usecase.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/remove_student_from_class_usecase.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/update_class_usecase.dart';

class ClassController extends ChangeNotifier {
  final UpdateClassUsecase _updateClassUsecase;
  final CreateClassUsecase _createClassUsecase;
  final GetAttendedClassesUsecase _getAttendedClassesUsecase;
  final GetLecturedClassesUsecase _getLecturedClassesUsecase;
  final GetClassMetricsUsecase _getClassMetricsUsecase;
  final RemoveStudentFromClassUsecase _removeStudentFromClassUsecase;

  ClassController(
    this._createClassUsecase,
    this._updateClassUsecase,
    this._getAttendedClassesUsecase,
    this._getLecturedClassesUsecase,
    this._getClassMetricsUsecase,
    this._removeStudentFromClassUsecase,
  );

  void cleanController(){
    _attendedClasses.clear();
    _lecturedClasses.clear();
  }


  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<ClassEntity> _attendedClasses = [];
  List<ClassEntity> get attendedClasses => _attendedClasses;

  List<ClassEntity> _lecturedClasses = [];
  List<ClassEntity> get lecturedClasses => _lecturedClasses;

  ClassMetricsEntity getClassMetrics(
    ClassEntity classEntity, {
    required String currentUserId,
  }) {
    return _getClassMetricsUsecase.call(
      classEntity,
      currentUserId: currentUserId,
    );
  }

  Future<bool> createClass(ClassEntity classEntity) async{

    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    final result = await _createClassUsecase.call(classEntity);

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (createdClass) {
        final List<ClassEntity> currentLecturedClasses = List.from(
          _lecturedClasses,
        );

        currentLecturedClasses.add(createdClass);

        _lecturedClasses = List.from(currentLecturedClasses);

        return true;
      },
    );

    _isLoading = false;

    notifyListeners();

    for (final classEntity in _lecturedClasses) {
      LoggingService.displayInfo("Class: ${classEntity.toMap()} ");
    }
    return success;
  }

  Future<bool> updateClass(ClassEntity classEntity) async{

    LoggingService.displayInfo("Atualizando turma");

    _isLoading = true;
    _errorMessage = null;

    notifyListeners();

    final result = await _updateClassUsecase.call(classEntity);

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (updatedClass) {
        final List<ClassEntity> currentLecturedClasses = List.from(
          _lecturedClasses,
        );

        currentLecturedClasses.removeWhere(
          (classEntity) => classEntity.classId == updatedClass.classId,
        );

        currentLecturedClasses.add(updatedClass);

        _lecturedClasses = List.from(currentLecturedClasses);

        return true;
      },
    );

    _isLoading = false;

    notifyListeners();

    return success;
  }

  Future<bool> getAttendedClasses(List<String> attendedClassesId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getAttendedClassesUsecase.call(attendedClassesId);

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (fetchedAttendedClasses) {
        _attendedClasses = List.from(fetchedAttendedClasses);

        return true;
      },
    );

    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> getLecturedClasses(List<String> lecturedClassesId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _getLecturedClassesUsecase.call(lecturedClassesId);

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (fetchedLecturedClasses) {
        _lecturedClasses = List.from(_lecturedClasses)
          ..addAll(fetchedLecturedClasses);

        return true;
      },
    );

    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> removeStudentFromClass({
    required String studentId,
    required String classId,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final Either<Failure, void> result =
        await _removeStudentFromClassUsecase.call(studentId, classId);

    final success = result.fold(
      (failure) {
        _errorMessage = failure.message;
        return false;
      },
      (_) {
        _lecturedClasses = _lecturedClasses
            .map(
              (classEntity) => classEntity.classId == classId
                  ? classEntity.copyWith(
                      members: classEntity.members
                          .where((member) => member.studentId != studentId)
                          .toList(),
                    )
                  : classEntity,
            )
            .toList();
        _attendedClasses = _attendedClasses
            .map(
              (classEntity) => classEntity.classId == classId
                  ? classEntity.copyWith(
                      members: classEntity.members
                          .where((member) => member.studentId != studentId)
                          .toList(),
                    )
                  : classEntity,
            )
            .toList();
        return true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }
}
