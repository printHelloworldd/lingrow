import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class GetThemeUc {
  final SharedPreferencesRepository repository;

  GetThemeUc({required this.repository});

  Future<Either<Failure, String>> call() async {
    return await repository.getTheme();
  }
}
