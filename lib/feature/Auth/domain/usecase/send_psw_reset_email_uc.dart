import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class SendPswResetEmailUc {
  AuthRepository authRepository;

  SendPswResetEmailUc({required this.authRepository});

  Future<void> call(String email) async {
    await authRepository.sendPasswordResetEmail(email);
  }
}
