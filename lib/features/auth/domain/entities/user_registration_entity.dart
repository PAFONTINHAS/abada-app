import 'package:firebase_auth/firebase_auth.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/entities/user_registration_params.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/tusca_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/tusca_status.dart';

class UserRegistrationEntity {
  
  UserRegistrationEntity({
    required this.uid,
    required this.cpf,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.belt,
    required this.nickname,
    required this.professor,
    this.userRole = 'unvalidatedUser',
    this.attendedClassess = const [],
    this.lecturedClasses = const [],
    this.isActive = true,
    this.tuscaEntity = const TuscaEntity(status: TuscaStatus.notApplicable)
  }); 

  final String uid;
  final String cpf;
  final String fullName;
  final String email;
  final String phone;
  final String nickname;
  final String belt;
  final String professor;
  final String userRole;
  final TuscaEntity tuscaEntity;
  List<String> attendedClassess;
  List<String> lecturedClasses;

  final bool isActive;

  factory UserRegistrationEntity.fromRegisterParams(
    UserCredential userCredential,
    UserRegistrationParams userRegistrationParams,
  ) {
    return UserRegistrationEntity(
      uid: userCredential.user!.uid,
      fullName: userRegistrationParams.fullName,
      email: userRegistrationParams.email,
      phone: userRegistrationParams.phone,
      cpf: userRegistrationParams.cpf,
      belt: userRegistrationParams.belt,
      nickname: userRegistrationParams.nickname,
      professor: userRegistrationParams.professorId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email.trim(),
      'phone': phone.trim(),
      'belt': belt.trim(),
      'cpf': cpf.trim(),
      'fullName': fullName.trim(),
      'nickname': nickname.trim(),
      'professor': professor.trim(),
      'userRole': userRole.trim(),
      'lecturedClasses': lecturedClasses,
      'attendedClasses': attendedClassess,
      'isActive': isActive,
      'tusca': tuscaEntity.toMap()
    };
  }
}
