import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_member_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/standard_class_usecase.dart';

class GetClassMembersUsecase extends StandardClassUsecase{

  GetClassMembersUsecase(super.classRepository);

  Future<Either<Failure, List<ClassMemberEntity>>> call(String classId){
    return classRepository.getClassMembers(classId);
  }
}