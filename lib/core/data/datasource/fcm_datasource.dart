import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FcmDatasource {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<String> getFCMToken(String userId, {String? newToken}) async {
    try {
      final notiSettings = await _firebaseMessaging.getNotificationSettings();
      if (notiSettings.authorizationStatus ==
          AuthorizationStatus.notDetermined) {
        await _firebaseMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
      }

      const vapidKey = String.fromEnvironment("WEB_VAPID_KEY");

      String? newToken = await _firebaseMessaging.getToken(vapidKey: vapidKey);

      if (newToken == null) throw Exception("Failed to get new FCM token");

      return newToken;
    } catch (e) {
      if (kDebugMode) {
        print("Failed to init notifications: $e");
      }
      throw Exception(e.toString());
    }
  }
}
