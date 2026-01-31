import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class ReloadCurrentUserUc {
  final AuthRepository authRepository;

  ReloadCurrentUserUc({required this.authRepository});

  Future<void> call() async {
    await authRepository.reloadCurrentUser();
  }
}
