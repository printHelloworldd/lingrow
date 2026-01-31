import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_dto_entity.dart';

abstract class LanguageRepository {
  Future<Either<Failure, List<LanguageDtoEntity>>> getLanguages();
}
