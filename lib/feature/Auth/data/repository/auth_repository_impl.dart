import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Auth/data/datasource/firebase_auth_datasource.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuthDatasource firebaseAuthDatasource;

  AuthRepositoryImpl({required this.firebaseAuthDatasource});

  @override
  Future<Either<Failure, UserCredential>> signUp(String email, password) async {
    try {
      final UserCredential userCredential = await firebaseAuthDatasource.signUp(
        email: email,
        password: password,
      );

      return Right(userCredential);
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseAuthFailure(e.message));
    } on Exception catch (e) {
      if (kDebugMode) {
        return Left(CommonFailure(e.toString()));
      } else {
        return Left(CommonFailure("Something went wrong. Try again later"));
      }
    }
  }

  @override
  Future<Either<Failure, UserCredential>> signIn(String email, password) async {
    try {
      final UserCredential userCredential = await firebaseAuthDatasource.signIn(
        email: email,
        password: password,
      );

      return Right(userCredential);
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseAuthFailure(e.message));
    } on Exception catch (e) {
      if (kDebugMode) {
        return Left(CommonFailure(e.toString()));
      } else {
        return Left(CommonFailure("Something went wrong. Try again later"));
      }
    }
  }

  @override
  Future<Either<Failure, UserCredential>> signInViaGoogle() async {
    try {
      final UserCredential userCredential = await firebaseAuthDatasource
          .signInViaGoogle();

      return Right(userCredential);
    } on FirebaseAuthException catch (e) {
      return Left(FirebaseAuthFailure(e.message));
    } on Exception catch (e) {
      if (kDebugMode) {
        return Left(CommonFailure(e.toString()));
      } else {
        return Left(CommonFailure("Something went wrong. Try again later"));
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    try {
      await firebaseAuthDatasource.signOut();

      return Right(unit);
    } catch (e) {
      return Left(CommonFailure("Failed to sign user out: $e"));
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await firebaseAuthDatasource.sendPasswordResetEmail(email);
  }

  @override
  Future<void> sendVerificationEmail() async {
    await firebaseAuthDatasource.sendVerificationEmail();
  }

  @override
  bool checkEmailVerification() {
    return firebaseAuthDatasource.checkEmailVerification();
  }

  @override
  String? getCurrentUserEmail() {
    return firebaseAuthDatasource.getCurrentUserEmail();
  }

  @override
  Future<void> reloadCurrentUser() async {
    await firebaseAuthDatasource.reloadCurrentUser();
  }

  @override
  String? getCurrentUserID() {
    return firebaseAuthDatasource.getCurrentUserID();
  }
}
