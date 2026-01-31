import 'package:dartz/dartz.dart';
import 'package:lingrow/core/domain/entity/failures/failure.dart';
import 'package:lingrow/core/domain/repository/firestore_repository.dart';
import 'package:lingrow/feature/Auth/domain/repository/auth_repository.dart';

class DeleteSetUc {
  final FirestoreRepository firestoreRepository;
  final AuthRepository authRepository;

  DeleteSetUc({
    required this.firestoreRepository,
    required this.authRepository,
  });

  Future<Either<Failure, Unit>> call(String setId) async {
    final String? userId = authRepository.getCurrentUserID();
    if (userId == null) {
      return Left(CommonFailure("Current user id is null"));
    }

    return await firestoreRepository.deleteSet(userId: userId, setId: setId);
  }
}
