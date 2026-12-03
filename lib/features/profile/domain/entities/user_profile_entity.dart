import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/tusca_entity.dart';


class UserProfileEntity {
  final String uid;
  final String cpf;
  final String nickname;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String currentBelt;
  final UserRole role;
  final TuscaEntity tusca;
  final String? photoUrl;
  final List<String> attendedClasses;
  final List<String> lecturedClasses;
  final bool isActive;
  final bool? displaySensitiveData;

  const UserProfileEntity({
    this.photoUrl,
    this.nickname = '',
    required this.uid,
    required this.cpf,
    required this.email,
    required this.role,
    required this.tusca,
    required this.isActive,
    required this.fullName,
    required this.phoneNumber,
    required this.currentBelt,
    required this.lecturedClasses,
    required this.attendedClasses,
    this.displaySensitiveData,
  });

  String get displayName {
    final parts = [
      nickname.trim(),
      fullName.trim(),
    ].where((part) => part.isNotEmpty).toList();
    return parts.join(' ');
  }

  UserProfileEntity copyWith({
    String? uid,
    String? nickname,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? currentBelt,
    UserRole? role,
    TuscaEntity? tusca,
    DateTime? tuscaExpirationDate,
    String? photoUrl,
    String? city,
    String? cpf,
    String? state,
    List<String>? attendedClasses,
    List<String>? lecturedClasses,
    bool? isActive,
    bool? displaySensitiveData,
  }) {
    return UserProfileEntity(
      uid: uid ?? this.uid,
      cpf: cpf ?? this.cpf,
      role: role ?? this.role,
      tusca: tusca ?? this.tusca,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
      photoUrl: photoUrl ?? this.photoUrl,
      nickname: nickname ?? this.nickname,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      currentBelt: currentBelt ?? this.currentBelt,
      attendedClasses: attendedClasses ?? this.attendedClasses,
      lecturedClasses: lecturedClasses ?? this.lecturedClasses,
      displaySensitiveData: displaySensitiveData ?? this.displaySensitiveData,
    );
  }
}
