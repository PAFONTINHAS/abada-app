import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sistema_abada_capoeira/core/errors/failure.dart';
import 'package:sistema_abada_capoeira/core/errors/exception_handler.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/entities/user_registration_entity.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/entities/user_credential_params.dart';
import 'package:sistema_abada_capoeira/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:sistema_abada_capoeira/features/auth/domain/entities/user_login_params.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<Either<Failure, UserRegistrationEntity>> registerUser(UserRegistrationEntity user) async {
    try {
      final docRef = _firestore.collection('users').doc(user.uid);

      await docRef.set(user.toMap());

      final userDevTest = {
        "nickname": user.nickname,
        "role": user.userRole,
        "email": user.email
      };

      await _firestore.collection("dev_test").doc("auth").update({
        "users.${user.uid}": userDevTest,
      });

      return Right(user);
    } catch (e) {
      return ExceptionHandler.handleException(
        exception: e,
        contextMessage: "registerUser",
      );
    }
  }

  @override
  Future<Either<Failure, UserCredential>> createUserCredential(
    UserCredentialParams userCredentialParams,
  ) async {
    try {
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: userCredentialParams.email,
            password: userCredentialParams.password,
          );

      return Right(userCredential);
    } catch (e) {
      return ExceptionHandler.handleException(
        exception: e,
        contextMessage: "createUserCredential",
      );
    }
  }


  @override
  Future<Either<Failure, UserCredential>> authenticateUser(
    UserLoginParams userLoginParams,
  ) async {
    try {
      final UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(
            email: userLoginParams.email,
            password: userLoginParams.password,
          );

      return Right(userCredential);
    } catch (e) {
      return ExceptionHandler.handleException(
        exception: e,
        contextMessage: "authenticateUser",
      );
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(User user) async {
    try {
      await user.delete();
      return const Right(null);
    } catch (exception) {
      return ExceptionHandler.handleException(
        exception: exception,
        contextMessage: 'deleteUser',
      );
    }
  }

  @override
  Future<Either<Failure, void>> logoutUser() async {
    try {
      await _auth.signOut();

      return Right(null);
    } catch (error) {
      return ExceptionHandler.handleException(
        exception: error,
        contextMessage: 'logoutUser',
      );
    }
  }
}
