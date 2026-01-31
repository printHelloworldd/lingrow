import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_dto_entity.dart';
import 'package:lingrow/core/domain/repository/language_repository.dart';

class GetLanguagesUc {
  final LanguageRepository languageRepository;

  GetLanguagesUc({required this.languageRepository});

  Future<Either<Failure, List<LanguageDtoEntity>>> call() async {
    return await languageRepository.getLanguages();
  }
}
