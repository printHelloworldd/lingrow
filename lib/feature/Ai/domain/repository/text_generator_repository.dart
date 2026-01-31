import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';

abstract class TextGeneratorRepository {
  Future<Either<Failure, String>> generateContent({
    required String language,
    required String lvl,
    required List<String> words,
  });
}
