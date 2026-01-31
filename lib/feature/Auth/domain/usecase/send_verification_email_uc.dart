import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class SendVerificationEmailUc {
  AuthRepository authRepository;

  SendVerificationEmailUc({required this.authRepository});

  Future<void> call() async {
    await authRepository.sendVerificationEmail();
  }
}
