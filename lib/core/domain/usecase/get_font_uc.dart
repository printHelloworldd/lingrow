import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class GetFontUc {
  final SharedPreferencesRepository repository;

  GetFontUc({required this.repository});

  Future<Either<Failure, String>> call() async {
    return await repository.getFont();
  }
}
