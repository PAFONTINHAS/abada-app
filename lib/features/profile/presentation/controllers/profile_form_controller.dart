import 'dart:typed_data';
import 'package:sistema_abada_capoeira/core/utils/abada_belts.dart';

import 'profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/user_profile_entity.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/validators/info_profile_validator.dart';

class ProfileFormController extends ChangeNotifier {


  final ProfileController _profileController;

  late final TextEditingController nameController = TextEditingController();
  late final TextEditingController emailController = TextEditingController();
  late final TextEditingController phoneController = TextEditingController();
  late final TextEditingController nicknameController = TextEditingController();
  late final TextEditingController beltController = TextEditingController();

  bool _initialized = false;
  bool isUploadingPhoto = false;
  bool isSaving = false;
  String? errorMessage;
  String? photoErrorMessage;

  void cleanController() {
    _initialized = false;
    isUploadingPhoto = false;
    isSaving = false;
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    nicknameController.clear();
    beltController.text = AbadaBelts.belts.first.belt;
  }

  ProfileFormController(this._profileController) {
    beltController.text = AbadaBelts.belts.first.belt;
  }

  void initialize(UserProfileEntity? profile) {
    if (_initialized || profile == null) return;

    nameController.text = profile.fullName;
    emailController.text = profile.email;
    phoneController.text = profile.phoneNumber;
    nicknameController.text = profile.nickname;
    beltController.text = AbadaBelts.belts.fromString(profile.currentBelt);
    _initialized = true;
  }

  bool get isInitialized => _initialized;
  bool get canEditBeltAndNicknameDirectly =>
      _profileController.userProfile.role.isUnvalidatedUser ||
      _profileController.userProfile.role.isProfessor ||
      _profileController.userProfile.role.isCoordinator;

  bool get isValid =>
      InfoProfileValidator.isValidFullName(nameController.text) &&
      InfoProfileValidator.isValidEmail(emailController.text) &&
      InfoProfileValidator.isValidPhoneNumber(phoneController.text);

  void clearChangeRequestFields() {
    nicknameController.clear();
    beltController.clear();
  }


  void setBeltController(String? value){

    if(value == null) return;

    beltController.text = value;

    notifyListeners();
  }

  Future<bool> save() async {
    if (!isValid) {
      errorMessage = 'Preencha nome, e-mail e telefone corretamente.';
      notifyListeners();
      return false;
    }

    final profile = _profileController.userProfile;

    isSaving = true;
    errorMessage = null;
    notifyListeners();
    try {
      final success = await _profileController.updatePersonalInfo(
        fullName: profile.fullName,
        email: emailController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        nickname: canEditBeltAndNicknameDirectly
            ? nicknameController.text.trim()
            : null,
        currentBelt: canEditBeltAndNicknameDirectly
            ? beltController.text.trim()
            : null,
      );
      if (!success) errorMessage = _profileController.errorMessage;
      return success;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> requestChange() async {
    final profile = _profileController.userProfile;
    final newNickname = nicknameController.text.trim();
    final newBelt = beltController.text.trim();

    if (newNickname.isEmpty && newBelt.isEmpty) {
      errorMessage = 'Informe um novo apelido ou uma nova corda.';
      notifyListeners();
      return false;
    }
    if (newNickname.isNotEmpty &&
        newNickname == profile.nickname &&
        newBelt.isEmpty) {
      errorMessage = 'Informe uma alteração diferente dos dados atuais.';
      notifyListeners();
      return false;
    }

    isSaving = true;
    errorMessage = null;
    notifyListeners();
    try {
      final success = await _profileController.requestBeltNicknameChange(
        originalBelt: profile.currentBelt,
        originalNickname: profile.nickname,
        newNickname: newNickname.isEmpty ? null : newNickname,
        newBelt: newBelt.isEmpty ? null : newBelt,
      );
      if (!success) errorMessage = _profileController.errorMessage;
      if (success) clearChangeRequestFields();
      return success;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> pickPhoto() async {
    if (isUploadingPhoto) return false;

    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (pickedFile == null) return false;

    isUploadingPhoto = true;
    photoErrorMessage = null;
    notifyListeners();

    try {
      final Uint8List imageBytes = await pickedFile.readAsBytes();
      final success = await _profileController.uploadProfilePhoto(imageBytes);
      if (!success) {
        photoErrorMessage = _profileController.errorMessage;
      }
      return success;
    } catch (error) {
      photoErrorMessage = error.toString();
      return false;
    } finally {
      isUploadingPhoto = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    nicknameController.dispose();
    beltController.dispose();
    super.dispose();
  }
}
