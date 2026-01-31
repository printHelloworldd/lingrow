import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:lingrow/core/data/datasource/shared_preferences_datasource.dart';
import 'package:lingrow/core/data/model/language_model.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/entity/language_entity.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class SharedPreferencesRepositoryImpl implements SharedPreferencesRepository {
  final SharedPreferencesDatasource sharedPreferencesDatasource;

  SharedPreferencesRepositoryImpl({required this.sharedPreferencesDatasource});

  @override
  Future<Either<Failure, LanguageEntity>> getCurrentLanguage() async {
    try {
      final String? rawResult = await sharedPreferencesDatasource
          .getCurrentLanguage();

      if (rawResult == null) {
        return Left(
          LocalStorageFailure(
            LocalFailureType.read,
            "Current language in shared preferences is null",
          ),
        );
      }

      final LanguageEntity lang = LanguageModel.fromJson(
        jsonDecode(rawResult),
      ).toEntity();

      return Right(lang);
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.read,
          "Failed to read current language from shared preferences",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, Unit>> saveCurrentLanguage(
    LanguageEntity language,
  ) async {
    try {
      final String langString = jsonEncode(
        LanguageModel.fromEntity(language).toJson(),
      );
      await sharedPreferencesDatasource.saveCurrentLanguage(langString);

      return Right(unit);
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.write,
          "Failed to save current language in shared preferences",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, String>> getFont() async {
    try {
      final String? font = await sharedPreferencesDatasource.getFont();

      if (font != null) {
        return Right(font);
      } else {
        return Left(LocalStorageFailure(LocalFailureType.read, "Font is null"));
      }
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.read,
          "Failed to get font in shared preferences",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, String>> getTheme() async {
    try {
      final String? theme = await sharedPreferencesDatasource.getTheme();

      if (theme != null) {
        return Right(theme);
      } else {
        return Left(
          LocalStorageFailure(LocalFailureType.read, "Theme is null"),
        );
      }
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.read,
          "Failed to get theme in shared preferences",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, String>> saveFont(String font) async {
    try {
      await sharedPreferencesDatasource.saveFont(font);

      return Right(font);
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.write,
          "Failed to save font in shared preferences",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, String>> saveTheme(String theme) async {
    try {
      await sharedPreferencesDatasource.saveTheme(theme);

      return Right(theme);
    } catch (e) {
      return Left(
        LocalStorageFailure(
          LocalFailureType.write,
          "Failed to save theme in shared preferences",
        ),
      );
    }
  }
}
