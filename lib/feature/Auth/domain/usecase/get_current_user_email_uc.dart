import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class GetCurrentUserEmailUc {
  final AuthRepository authRepository;

  GetCurrentUserEmailUc({required this.authRepository});

  String? call() {
    return authRepository.getCurrentUserEmail();
  }
}
