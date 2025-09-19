import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:e_messenger/app/modules/notification_module/notifications_controller.dart';
import 'package:e_messenger/app/modules/notification_module/push_notification_service.dart';
import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/noticeBoard_response/noticeBoard_response.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

class WelcomePageController extends GetxController {
  var showLoader = false.obs;
  int currentPageIndex = 0; // No longer an observable
  late Timer timer;
  final PageController pageController = PageController();
  List<NoticeBoardData> noticeBoardList = []; // No longer an observable
  var schName;
  var parntID = "".obs;

  @override
  void onInit() {
    super.onInit();
    getParentID();
    // if (Get.arguments != null) {
    //   parntID = Get.arguments["parentIDD"];
    // }
    startAutoSlide();
    getNoticeBoardData();
    //schName = Get.arguments["schoolName"];
    if (parntID.value != "0") {
      updateFCmTokenAPi();
      updateLastTimeAPi();
    }
  }

  Future<void> getParentID() async {
    parntID.value = await SecureStorage().readSecureData('parentId');
    update();
    print("parntID name${parntID.value}");
  }

  void startAutoSlide() {
    timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (currentPageIndex < noticeBoardList.length - 1) {
        currentPageIndex++;
      } else {
        currentPageIndex = 0; // Loop back to the first page
      }

      // Animate to the next page
      pageController.animateToPage(
        currentPageIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

      update(); // Trigger UI rebuild in GetBuilder
    });
  }

  @override
  void onClose() {
    timer.cancel(); // Cancel the timer to prevent memory leaks
    pageController.dispose(); // Dispose the page controller
    super.onClose();
  }

  Future<Uint8List?> generateVideoThumbnail(String videoPath) async {
    final thumbnail = await VideoThumbnail.thumbnailData(
      video: videoPath,
      imageFormat: ImageFormat.JPEG,
      maxWidth: 400,
      quality: 75,
    );
    return thumbnail;
  }

  void getNoticeBoardData() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    showLoader.value = true;
    update(); // Update UI to show loader
    String? loginToken = await SecureStorage().readSecureData('token');
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    var client = ApiClient();
    client.getNoticeBoardDataApi("$mobileNo", "Bearer $loginToken").then((value) {
      showLoader.value = false;
      if (value.status == true) {
        noticeBoardList = value.data!;
        //parntID = parentId;

        update(); // Update UI with the new data
        print("========${noticeBoardList[5].document_type}");
      } else {
        print("pragya");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("errrrr ${error}");
      if (error is DioException) {
        var err = error as DioException;
        // if (err.message == "Unauthorized: Invalid or expired token") {
        //   Get.offAllNamed(Routes.login);
        // }
      }
      update(); // Update UI to hide loader in case of error
    });
  }

  Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    // If you're going to use other Firebase services in the background, such as Firestore,
    // make sure you call `initializeApp` before using other Firebase services.
    PushNotificationService.onMessageHandler(message);
  }

  void updateFCmTokenAPi() async {
    //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await NotificationsController.initializeLocalNotifications();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
    FirebaseMessaging.onMessage.listen(PushNotificationService.onMessageHandler);
    final fcmToken = await FirebaseMessaging.instance.getToken();
    print("FCMToken---- in welcome screen $fcmToken");
    showLoader.value = true;
    final client = ApiClient();
    String? parentId = await SecureStorage().readSecureData('parentId');
    print("---parentId--${parentId}");

    Map<String, String> data = {"id": parentId.toString(), "fcm_token": fcmToken.toString()};
    await client.tokenUpdateApi(data).then((value) async {
      showLoader.value = false;
      if (value.status == true) {
        print("FCM token send update Api run succefully${value.message}");
      } else {}
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("In Catch error ${stackTrace}");
      print("In Catch error ${error}");
    });
  }

  void updateLastTimeAPi() async {
    showLoader.value = true;
    final client = ApiClient();
    String currentDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    print("currentDate===++${currentDate}");
    String? parentId = await SecureStorage().readSecureData('parentId');
    print("---parentId--${parentId}");

    Map<String, String> data = {"id": parentId.toString(), "last_visit_on": currentDate};
    await client.updateLastTime(data).then((value) async {
      showLoader.value = false;
      if (value.status == true) {
        print("Last Time Update Api run succefully${value.message}");
      } else {}
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("In Catch error ${stackTrace}");
      print("In Catch error ${error}");
    });
  }
}
