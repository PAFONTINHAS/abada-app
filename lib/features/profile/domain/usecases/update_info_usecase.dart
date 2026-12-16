import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/repository/profile_repository.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/validators/info_profile_validator.dart';

class UpdateProfileInfoUseCase {
  final ProfileRepository repository;

  UpdateProfileInfoUseCase(this.repository);

  Future<Either<Failure, UserProfileEntity>> execute({
    required UserProfileEntity userProfileEntity,
    required String fullName,
    required String email,
    required String phoneNumber,
    String? nickname,
    String? currentBelt,
  }) async {
    if (!InfoProfileValidator.isValidFullName(fullName)) {
      return const Left(ValidationFailure('Invalid full name'));
    }

    if (!InfoProfileValidator.isValidEmail(email)) {
      return const Left(ValidationFailure('Invalid email'));
    }

    if (!InfoProfileValidator.isValidPhoneNumber(phoneNumber)) {
      return const Left(ValidationFailure('Invalid phone number'));
    }

    final updatedUserEntity = userProfileEntity.copyWith(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      nickname: nickname,
      currentBelt: currentBelt,
    );

    return await repository.updateUserEntity(updatedUserEntity);
  }
}
