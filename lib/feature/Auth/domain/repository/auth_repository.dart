import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserCredential>> signUp(String email, password);
  Future<Either<Failure, UserCredential>> signIn(String email, password);
  Future<Either<Failure, UserCredential>> signInViaGoogle();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> sendVerificationEmail();
  String? getCurrentUserEmail();
  String? getCurrentUserID();
  bool checkEmailVerification();
  Future<void> reloadCurrentUser();
  Future<Either<Failure, Unit>> signOut();
}
