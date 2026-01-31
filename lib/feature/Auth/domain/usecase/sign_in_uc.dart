import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class SignInUc {
  final AuthRepository authRepository;

  SignInUc(this.authRepository);

  Future<Either<Failure, UserCredential>> call(String email, password) async {
    if (email.trim().isEmpty) {
      return Left(CommonFailure("Email cannot be empty"));
    } else if (password.trim().isEmpty) {
      return Left(CommonFailure("Password cannot be empty"));
    }

    return await authRepository.signIn(email, password);
  }
}
