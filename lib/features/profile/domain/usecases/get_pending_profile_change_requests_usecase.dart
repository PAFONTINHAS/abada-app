import 'package:dartz/dartz.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/profile_change_request_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/repository/profile_repository.dart';

class GetPendingProfileChangeRequestsUseCase {
  final ProfileRepository repository;

  GetPendingProfileChangeRequestsUseCase(this.repository);

  Future<Either<Failure, List<ProfileChangeRequestEntity>>> execute() async {
    final result = await repository.getPendingChangeRequests();

    return result.map((requests) {
      requests.sort(
        (first, second) => second.requestDate.compareTo(first.requestDate),
      );
      return requests;
    });
  }
}
