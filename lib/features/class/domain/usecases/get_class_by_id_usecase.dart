import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/standard_class_usecase.dart';

class GetClassByIdUsecase extends StandardClassUsecase{

  GetClassByIdUsecase(super.classRepository);

  Future<Either<Failure, ClassEntity>> call(String classId) async{
    return await classRepository.getClassById(classId);
  }
}