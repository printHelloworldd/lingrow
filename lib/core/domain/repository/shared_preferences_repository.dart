import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';

abstract class SharedPreferencesRepository {
  Future<Either<Failure, Unit>> saveCurrentLanguage(LanguageEntity language);
  Future<Either<Failure, LanguageEntity>> getCurrentLanguage();

  Future<Either<Failure, String>> saveTheme(String theme);
  Future<Either<Failure, String>> getTheme();

  Future<Either<Failure, String>> saveFont(String font);
  Future<Either<Failure, String>> getFont();
}
