import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_member_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/repository/class_repository.dart';
import 'package:sistema_abada_capoeira/features/class/data/datasources/class_remote_datasource/class_remote_datasource.dart';

class ClassRepositoryImpl implements ClassRepository {
  final ClassRemoteDatasource remoteDatasource;

  ClassRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, List<ClassEntity>>> getClassesByIdList(
    List<String> classesId,
  ) async {
    return await remoteDatasource.getClassesByIdList(classesId);
  }

  @override
  Future<Either<Failure, void>> addStudentToClass(
    String studentId,
    String classId,
  ) async {
    return await remoteDatasource.addStudentToClass(studentId, classId);
  }

  @override
  Stream<List<ClassEntity>> getClassesForLocation(String locationId) {
    return remoteDatasource.getClassesForLocation(locationId);
  }

  @override
  Future<Either<Failure, ClassEntity>> createClass(ClassEntity classEntity) async{

    return await remoteDatasource.createClass(classEntity);

  }
  @override
  Future<Either<Failure, ClassEntity>> updateClass(ClassEntity classEntity) async{

    return await remoteDatasource.updateClass(classEntity);
  }

  @override
  Future<Either<Failure, void>> removeStudentFromClass(String studentId, String classId) async{
    return await remoteDatasource.removeStudentFromClass(studentId, classId);
  }

  @override
  Future<Either<Failure, void>> leaveClass(String classId) async {
    return await remoteDatasource.leaveClass(classId);
  }

  @override
  Future<Either<Failure, List<ClassMemberEntity>>> getClassMembers(String classId) async{
    return await remoteDatasource.getClassMembers(classId);
  }

  @override
  Future<Either<Failure, ClassEntity>> getClassById(String classId) async{
    return await remoteDatasource.getClassById(classId);
  }


}
