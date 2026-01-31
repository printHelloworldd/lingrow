// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:lingrow/core/domain/entity/failures/daily_limit_exceeded_failure.dart';

import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/feature/Ai/data/datasource/text_generator_datasource.dart';
import 'package:lingrow/feature/Ai/data/model/gemini_response.dart';
import 'package:lingrow/feature/Ai/data/model/text_generation_dto.dart';
import 'package:lingrow/feature/Ai/domain/repository/text_generator_repository.dart';
import 'package:lingrow/feature/Auth/data/datasource/firebase_auth_datasource.dart';
import 'package:lingrow/feature/subscription/data/datasource/revenuecat_datasource.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class TextGeneratorRepositoryImpl implements TextGeneratorRepository {
  final TextGeneratorDatasource textGeneratorDatasource;
  final FirebaseAuthDatasource firebaseAuthDatasource;
  final RevenuecatDatasource revenuecatDatasource;

  TextGeneratorRepositoryImpl({
    required this.textGeneratorDatasource,
    required this.firebaseAuthDatasource,
    required this.revenuecatDatasource,
  });

  @override
  Future<Either<Failure, String>> generateContent({
    required String language,
    required String lvl,
    required List<String> words,
  }) async {
    try {
      final CustomerInfo? customerInfo = await revenuecatDatasource
          .getCustomerInfo();
      final String? appUserId = customerInfo?.originalAppUserId;

      if (appUserId == null) {
        return Left(CommonFailure("App user ID is null"));
      }

      final TextGenerationDto dto = TextGenerationDto(
        language: language,
        languageLvl: lvl,
        words: words,
        appUserId: appUserId,
      );

      final String? jwt = await firebaseAuthDatasource.getUserIdToken();

      final String authHeader = "Bearer $jwt";

      final GeminiResponse response = await textGeneratorDatasource
          .generateText(dto, authHeader);

      final String generatedText =
          response.candidates.first.content.parts.first.text;

      return Right(generatedText);
    } on DioException catch (e) {
      if (kDebugMode) {
        print(e);
      }
      if (e.response?.statusCode == 429) {
        return Left(DailyLimitExceededFailure(e.response?.data));
      }

      return Left(CommonFailure(e.toString()));
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return Left(CommonFailure(e.toString()));
    }
  }
}
