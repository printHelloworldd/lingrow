import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class GoogleSignInUc {
  final AuthRepository authRepository;

  GoogleSignInUc(this.authRepository);

  Future<Either<Failure, UserCredential>> call() async {
    return await authRepository.signInViaGoogle();
  }
}
