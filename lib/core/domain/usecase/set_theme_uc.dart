import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class SetThemeUc {
  final SharedPreferencesRepository repository;

  SetThemeUc({required this.repository});

  Future<Either<Failure, String>> call(String theme) async {
    return await repository.saveTheme(theme);
  }
}
