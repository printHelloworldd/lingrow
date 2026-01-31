import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class SignUpUc {
  final AuthRepository authRepository;

  SignUpUc({required this.authRepository});

  Future<Either<Failure, UserCredential>> call(
    String email,
    String password,
  ) async {
    if (email.isEmpty) {
      return Left(CommonFailure("Email cannot be empty"));
    } else if (password.isEmpty) {
      return Left(CommonFailure("Password cannot be empty"));
    }

    return await authRepository.signUp(email, password);
  }
}
