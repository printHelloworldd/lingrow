import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class GetCurrentLanguageUc {
  final SharedPreferencesRepository repository;

  GetCurrentLanguageUc({required this.repository});

  Future<Either<Failure, LanguageEntity>> call() async {
    return await repository.getCurrentLanguage();
  }
}
