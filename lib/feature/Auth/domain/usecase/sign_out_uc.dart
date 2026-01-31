import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class SignOutUc {
  final AuthRepository authRepository;

  SignOutUc({required this.authRepository});

  Future<Either<Failure, Unit>> call() async {
    return authRepository.signOut();
  }
}
