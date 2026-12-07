import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_migration_request_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/entities/class_request_entry_entity.dart';
import 'package:sistema_abada_capoeira/features/class/domain/usecases/standard_class_usecase.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/repository/membership_validation_repostitory.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';

class CreateClassEntryRequestUsecase{


  CreateClassEntryRequestUsecase(this.membershipValidationRepository);

  MembershipValidationRepository membershipValidationRepository;

  Future<Either<Failure, void>> call(ClassRequestEntryEntity classEntryRequest, UserProfileEntity userProfile) async{
    
    MembershipRequest request = MembershipRequest(
      id: '',
      requestedAt: DateTime.now(),
      classId: classEntryRequest.classId,
      memberId: userProfile.uid,
      className: classEntryRequest.classUnit,
      memberBelt: userProfile.currentBelt,
      memberName: userProfile.fullName,
      professorId: classEntryRequest.professorId,
      memberNickname: userProfile.nickname,
    );

    return await membershipValidationRepository.createMembershipRequest(request);

  }
}