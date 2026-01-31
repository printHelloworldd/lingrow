import 'package:lingrow/core/domain/repository/firebase_messaging_repository.dart';

class InitNotificationsUc {
  final FirebaseMessagingRepository repository;

  InitNotificationsUc({required this.repository});

  Future<void> call(String userID) async {
    await repository.initNotifications(userID);
  }
}
