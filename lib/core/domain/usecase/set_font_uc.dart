import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/shared_preferences_repository.dart';

class SetFontUc {
  final SharedPreferencesRepository repository;

  SetFontUc({required this.repository});

  Future<Either<Failure, String>> call(String font) async {
    return await repository.saveFont(font);
  }
}
