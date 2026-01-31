import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class SetLanguageUc {
  final SharedPreferencesRepository repository;

  SetLanguageUc({required this.repository});

  Future<Either<Failure, Unit>> call(LanguageEntity language) async {
    return await repository.saveCurrentLanguage(language);
  }
}
