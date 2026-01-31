// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:lingrow/core/data/datasource/language_datasource.dart';
import 'package:lingrow/core/data/model/language_dto_model.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_dto_entity.dart';
import 'package:lingrow/core/domain/repository/language_repository.dart';
import 'package:lingrow/feature/Auth/data/datasource/firebase_auth_datasource.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  final LanguageDatasource languageDatasource;
  final FirebaseAuthDatasource firebaseAuthDatasource;

  LanguageRepositoryImpl({
    required this.languageDatasource,
    required this.firebaseAuthDatasource,
  });

  @override
  Future<Either<Failure, List<LanguageDtoEntity>>> getLanguages() async {
    try {
      final String? jwt = await firebaseAuthDatasource.getUserIdToken();
      final String authHeader = "Bearer $jwt";

      final List<LanguageDtoModel> languages = await languageDatasource
          .getLanguages(authHeader);

      final List<LanguageDtoEntity> entities = languages
          .map((lang) => lang.toEntity())
          .toList();

      return Right(entities);
    } catch (e) {
      return Left(CommonFailure(e.toString()));
    }
  }
}
