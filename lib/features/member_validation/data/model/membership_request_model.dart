//entidade preparada para conversar com o Firebase.
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/membership_request.dart';
import '../../domain/entities/membership_request_status.dart';

class MembershipRequestModel extends MembershipRequest {
  const MembershipRequestModel({
    super.updatedAt,
    super.changeReason,
    super.rejectionReason,
    super.migrationReason,

    required super.id, //super significa = herda da classe pai
    required super.status,
    required super.classId,
    required super.memberId,
    required super.className,
    required super.memberName,
    required super.memberBelt,
    required super.professorId,
    required super.requestedAt,
    required super.memberNickname,
  });

  factory MembershipRequestModel.fromMap(DocumentSnapshot doc)
  {

    final data = doc.data() as Map<String, dynamic>;

    return MembershipRequestModel(
      id: doc.id, //nome atributo : string id declarada
      memberId: data['memberId'], //procura no obj map, o valor 'memberId' da chave memberId
      professorId: data['professorId'],
      classId: data['classId'],
      status: MembershipRequestStatus.values.byName(
        data['status'], //procura no obj map um valor 'status'
      ),
      className: data['className'],
      memberName: data['memberName'],
      memberNickname: data['memberNickname'],
      migrationReason: data['migrationReason'],
      rejectionReason: data['rejectionReason'],
      changeReason: data['changeReason'],
      requestedAt: data['requestedAt'].toDate(),
      updatedAt: data['updatedAt']?.toDate(),
      memberBelt: data['memberBelt'],
    );
  }

  factory MembershipRequestModel.fromEntity(MembershipRequest request) {
    return MembershipRequestModel(
      id: request.id,
      status: request.status,
      classId: request.classId,
      memberId: request.memberId,
      updatedAt: request.updatedAt,
      className: request.className,
      memberName: request.memberName,
      memberBelt: request.memberBelt,
      professorId: request.professorId,
      requestedAt: request.requestedAt,
      changeReason: request.changeReason,
      memberNickname: request.memberNickname,
      migrationReason: request.migrationReason,
      rejectionReason: request.rejectionReason,
    );
  }

  Map<String, dynamic> toMap() {
    //transforma o obj em map para o firebase conseguir entender
    //obj                               em         map
    //  MembershipRequestModel(         ->      {
    //   memberId: '123',               ->      'memberId': '123',
    //   professorId: '456',            ->      'professorId': '456',
    //   belt: 'Amarela',               ->      'belt': 'Amarela',
    //    )                             ->      }
    return {
      'memberId': memberId,
      'professorId': professorId,
      'classId': classId,
      'status': status.name,
      'rejectionReason': rejectionReason,
      'changeReason': changeReason,
      'requestedAt': requestedAt,
      'updatedAt': updatedAt,
      'className': className,
      'memberName': memberName,
      'migrationReason': migrationReason,
      'memberNickname': memberNickname,
      'memberBelt': memberBelt,
    };
  }
}
