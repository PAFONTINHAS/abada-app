// data/models/user_profile_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/extensions/user_role_extension.dart';
import 'package:sistema_abada_capoeira/features/profile/data/models/tusca_entity_model.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/tusca_entity.dart';

class UserProfileModel extends UserProfileEntity {
  const UserProfileModel({
    required super.uid,
    required super.role,
    required super.cpf,
    required super.tusca,
    required super.email,
    required super.fullName,
    required super.phoneNumber,
    required super.currentBelt,
    required super.attendedClasses,
    required super.lecturedClasses,
    super.nickname,
    super.photoUrl,
    super.isActive = true,
    super.displaySensitiveData,
  });

  factory UserProfileModel.fromEntity(UserProfileEntity profile) {

    return UserProfileModel(
      cpf: profile.cpf,
      uid: profile.uid,
      role: profile.role,
      tusca: profile.tusca,
      email: profile.email,
      nickname: profile.nickname,
      fullName: profile.fullName,
      isActive: profile.isActive,
      photoUrl: profile.photoUrl,
      phoneNumber: profile.phoneNumber,
      currentBelt: profile.currentBelt,
      attendedClasses: profile.attendedClasses,
      lecturedClasses: profile.lecturedClasses,
      displaySensitiveData: profile.displaySensitiveData
    );
  }

  factory UserProfileModel.fromSnapshot(DocumentSnapshot document) {
    final data = document.data() as Map<String, dynamic>;

    final UserRole userRole = UserRoleExtension.getFromString(data['userRole']);
    final TuscaEntity tuscaEntity = TuscaEntityModel.fromSnapshotData(data['tusca']);

    return UserProfileModel(
      role: userRole,
      uid: document.id,
      tusca: tuscaEntity,
      email: data['email'] ?? '',
      photoUrl: data['photoUrl'],
      nickname: data['nickname'] ?? '',
      fullName: data['fullName'] ?? '',
      cpf: data['cpf'] ?? '',
      isActive: data['isActive'] ?? true,
      phoneNumber: data['phoneNumber'] ?? data['phone'] ?? '',
      currentBelt: data['currentBeltName'] ?? data['belt'] ?? '',
      attendedClasses: List.from(data['attendedClasses'] ?? []), 
      lecturedClasses: List.from(data['lecturedClasses'] ?? []),
      displaySensitiveData: data['displaySensitiveData'],
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'cpf': cpf,
      'email': email,
      'nickname': nickname,
      'fullName': fullName,
      'photoUrl': photoUrl,
      'isActive': isActive,
      'userRole': role.name,
      'tusca': tusca.toMap(),
      'phoneNumber': phoneNumber,
      'currentBeltName': currentBelt,
      'attendedClasses': attendedClasses,
      'lecturedClasses': lecturedClasses,
      'displaySensitiveData': displaySensitiveData
    };
  }

}
