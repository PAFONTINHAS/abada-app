import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/entities/membership_request.dart';
import 'package:sistema_abada_capoeira/features/member_validation/domain/repository/membership_validation_repostitory.dart';

class GetRequestByUserIdUsecase {

  MembershipValidationRepository membershipValidationRepository;

  GetRequestByUserIdUsecase(this.membershipValidationRepository);

  Future<Either<Failure, MembershipRequest?>> call(String userId) async{

    return await membershipValidationRepository.getRequestByUserId(userId);
  }

}