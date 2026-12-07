import 'package:dartz/dartz.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/core/errors/exception_handler.dart';
import 'package:sistema_abada_capoeira/core/services/logging_service.dart';
import 'package:sistema_abada_capoeira/core/constants/database_constants.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/data/models/class_entity_model.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_member_entity.dart';
import 'package:sistema_abada_capoeira/features/class/data/models/class_member_entity_model.dart';
import 'package:sistema_abada_capoeira/features/class/data/datasources/class_remote_datasource/class_remote_datasource.dart';

class ClassRemoteDatasourceImpl implements ClassRemoteDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  @override
  Stream<List<ClassEntity>> getClassesForLocation(String locationId) {
    final stream = _firestore
        .collection('classes')
        .where('locationId', isEqualTo: locationId)
        .snapshots();

    return stream.map((documentList) {
      return documentList.docs
          .map((doc) => ClassEntityModel.fromSnapshot(doc))
          .toList();
    });
  }

  @override
  Future<Either<Failure, ClassEntity>> createClass(
    ClassEntity classEntity,
  ) async {
    try {
      final model = ClassEntityModel.fromEntity(classEntity);

      final documentReference = _firestore
          .collection(DBCollections.classesCollection)
          .doc();

      await documentReference.set(model.toMap());

      LoggingService.displayInfo(model.toMap());

      return Right(model.copyWith(classId: documentReference.id));
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "createClass",
      );
    }
  }

  @override
  Future<Either<Failure, ClassEntity>> updateClass(
    ClassEntity classEntity,
  ) async {
    try {
      final model = ClassEntityModel.fromEntity(classEntity);

      final documentReference = _firestore
          .collection(DBCollections.classesCollection)
          .doc(model.classId);

      await documentReference.update(model.toMap());

      return Right(model);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "updateClass",
      );
    }
  }

  @override
  Future<Either<Failure, List<ClassEntity>>> getClassesByIdList(List<String> classesId) async {
    try {
      if (classesId.isEmpty) return Right([]);

      final snapshots = await _firestore
          .collection('classes')
          .where(FieldPath.documentId, whereIn: classesId)
          .get();

      final List<ClassEntity> classes = snapshots.docs
        .map((doc) => ClassEntityModel.fromSnapshot(doc))
        .toList();

      return Right(classes);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "getClassesByIdList",
      );
    }
  }
  
  @override
  Future<Either<Failure, List<ClassMemberEntity>>> getClassMembers(String classId) async{

   try{

    final callable = _functions.httpsCallable("getClassMembersData");

    final response = await callable.call(classId);

    final List<dynamic> membersData = response.data['members'];


      final members = membersData
        .map((data) => ClassMemberEntityModel.fromMap(data))
        .toList();

    return Right(members);

   }catch(exception){
    return ExceptionHandler.handleException(exception: exception, contextMessage: "getClassMembers");
   } 
  }



  @override
  Future<Either<Failure, void>> addStudentToClass(
    String studentId,
    String classId,
  ) async {
    try {
      final callable = _functions.httpsCallable(
        "approveMemberRequestAndAddToClass",
      );

      await callable.call({'memberId': studentId, 'classId': classId});

      return Right(null);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "addStudentToClass",
      );
    }
  }

  @override
  Future<Either<Failure, void>> removeStudentFromClass(
    String studentId,
    String classId,
  ) async {
    try {
      final callable = _functions.httpsCallable("removeMemberFromClass");

      await callable.call({'memberId': studentId, 'classId': classId});

      return Right(null);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "removeStudentFromClass",
      );
    }
  }


  @override
  Future<Either<Failure, ClassEntity>> getClassById(String classId) async{
    try {
      
      final classDoc = await _firestore.collection(DBCollections.classesCollection).doc(classId).get();

      final classModel = ClassEntityModel.fromSnapshot(classDoc);

      return Right(classModel);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "leaveClass",
      );
    }
  }

  @override
  Future<Either<Failure, void>> leaveClass(String classId) async {
    try {
      final callable = _functions.httpsCallable("leaveClass");

      await callable.call({'classId': classId});

      return Right(null);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: "leaveClass",
      );
    }
  }
}
