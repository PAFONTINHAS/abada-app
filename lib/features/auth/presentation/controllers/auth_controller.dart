import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/usecases/logout_user_usecase.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/usecases/delete_user_usecase.dart';
import 'package:sistema_abada_capoeira/features/auth/presentation/models/auth_status.dart';
import 'package:sistema_abada_capoeira/features/profile/domain/entities/acess_profile.dart';

class AuthController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final LogoutUserUsecase _logoutUserUsecase;
  final DeleteUserUseCase _deleteUserUseCase;

  AuthController(this._logoutUserUsecase, this._deleteUserUseCase) {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }
  
  void cleanController(){
    _user = null;
    _userRole = UserRole.unknown;
    _status = AuthStatus.initializing;
    _isLoading = false;
    _isRegistering = false;
    _isSigningIn = false;
  }

  User? _user;
  User? get user => _user;

  UserRole _userRole = UserRole.unknown;
  UserRole get userRole => _userRole;

  AuthStatus _status = AuthStatus.initializing;
  AuthStatus get status => _status;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isRegistering = false;
  bool get isRegistering => _isRegistering;

  bool _isSigningIn = false;
  bool get isSigningIn => _isSigningIn;

  void _onAuthStateChanged(User? changedUser) {
    _user = changedUser;

    if (_user == null) {
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return;
    }

    if((!_isRegistering || !_isSigningIn) && _userRole != UserRole.unknown){

      _status = AuthStatus.authenticated;

      notifyListeners();
    }

  }
  
  Future<bool> switchDevProfile({
    required String email,
    required UserRole targetRole,
  }) async {
    try {
      // 1. Notifica o estado inicializando (faz o AppRouter jogar para a splash)
      notifyListeners();

      // 2. Faz o login real no Firebase com a senha padrão dos perfis dev
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: '!Senha123456',
      );

      _user = credential.user;

      setAuthStatus(AuthStatus.initializing);
      
      return true;
    } catch (e) {
      // Caso falhe, retorna ao estado desautenticado ou trata o erro
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return false;
    }
  }

  Future<bool> logoutUser() async {
    final result = await _logoutUserUsecase.call();

    return result.fold((failure) => false, (_) => true);
  }

  Future<bool> deleteCurrentUser() async {
    final currentUser = _user;
    if (currentUser == null) return false;

    final result = await _deleteUserUseCase.execute(currentUser);
    return result.fold((failure) => false, (_) => true);
  }

  void setAuthStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }

  void setUserRole(UserRole userRole) {
    _userRole = userRole;
    notifyListeners();
  }

  void setAuthenticatedUser({required UserRole role}) {
    _userRole = role;
    _status = AuthStatus.authenticated;

    notifyListeners();
  }
}
