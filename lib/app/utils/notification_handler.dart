import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationHandler {
  // Function to request notification permissions
  static Future<void> requestNotificationPermissions() async {
    final messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print("User granted notification permissions");
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print("User granted provisional notification permissions");
    } else {
      print("User declined or has not accepted notification permissions");
    }
  }
}