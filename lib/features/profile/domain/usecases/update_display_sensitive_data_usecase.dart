import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/repository/profile_repository.dart';

class UpdateDisplaySensitiveDataUsecase {

  ProfileRepository repository;

  UpdateDisplaySensitiveDataUsecase(this.repository);


  Future<Either<Failure, void>> call(UserProfileEntity profile, bool displaySensitiveData) async{

    if(displaySensitiveData == profile.displaySensitiveData) return Right(null);

    final updatedUserProfile = profile.copyWith(displaySensitiveData: displaySensitiveData);

    return await repository.updateUserEntity(updatedUserProfile);

  } 

}