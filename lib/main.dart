import 'package:e_messenger/app/modules/notification_module/notifications_controller.dart';
import 'package:e_messenger/app/modules/notification_module/push_notification_service.dart';
import 'package:e_messenger/app/utils/notification_handler.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'firebase_options.dart';

// Background message handler
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  PushNotificationService.onMessageHandler(message);
}

// Main function
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.remove();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize Awesome Notifications
  await NotificationsController.initializeLocalNotifications();

  // Clear any previously processed message IDs to prevent duplicates
  PushNotificationService.clearProcessedMessages();

  // Request notification permissions for iOS
  await NotificationHandler.requestNotificationPermissions();

  // Get the APNs token (iOS specific)
  String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
  if (apnsToken != null) {
    print("APNs Token: $apnsToken");
  } else {
    print("Failed to retrieve APNs token.");
  }

  // Initialize the FCM token
  final fcmToken = await FirebaseMessaging.instance.getToken();
  print("FCM Token: $fcmToken");

  // Store the FCM token securely
  await SecureStorage().writeSecureData("fcmToken", fcmToken ?? "null");

  // Initialize background message handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Set foreground notification options
  FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  // Listen for incoming messages in the foreground
  FirebaseMessaging.onMessage.listen(PushNotificationService.onMessageHandler);

  // Retrieve the login token and determine the initial route
  String? login = await SecureStorage().readSecureData('token');
  String initialRoute =
      (login != null && login.isNotEmpty) ? Routes.welcomePage : Routes.login;
  print("route value :- ${initialRoute}");

  runApp(MyApp(initialRoute: initialRoute));
}

// MyApp widget
class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({
    super.key,
    required this.initialRoute,
  });

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge, overlays: []);
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: initialRoute,
      getPages: AppPages.routes,
      title: 'eMessenger',
      themeMode: ThemeMode.light,
    );
  }
}
