import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class CheckEmailVerificationUc {
  final AuthRepository authRepository;

  CheckEmailVerificationUc({required this.authRepository});

  bool call() {
    return authRepository.checkEmailVerification();
  }
}
