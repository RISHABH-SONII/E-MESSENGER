import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'notifications_utils.dart';

class PushNotificationService {
  static Future backgroundHandler(RemoteMessage message) async {
    print('onBackground Handler ${message.messageId}');

    try {
      if (message.data.isNotEmpty) {
        var data = convertPayloadData(message.data);
        NotificationUtils.showNotificationFromJson(data);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  static Future onMessageHandler(RemoteMessage message) async {
    print("OnEventFire");
    print('onMessageHandler Handler ${message.messageId}');
    try {
      if (message.data.isNotEmpty) {
        var data = convertPayloadData(message.data);

        NotificationUtils.showNotificationFromJson(data);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  static Future onMessageOpenApp(RemoteMessage message) async {
    print('onMessageOpenApp Handler ${message.messageId}');

    /* try {
      if (message.data.isNotEmpty) {
        var data = convertPayloadData(message.data);
        NotificationUtils.showNotificationFromJson(message.data);
      }
    } catch (e) {
      print(e.toString());
    }*/
  }

  static void sendTestNotification(){
   var data =  {
      "title": "test 501",
    "body": "Your Notification Body",
    "channelKey" : "basic_channel"
  };

   var mData = convertPayloadData(data);

   NotificationUtils.showNotificationFromJson(mData);
  }

  static Map<String, dynamic> convertPayloadData(notificationData) {
    var ranNum = getRandomInt(1, 5000);

    var data = {
      "content": {
        "id": ranNum,
        "channelKey": notificationData["channelKey"],
        "title": notificationData["title"],
        "body": notificationData["body"],
        /* "notificationLayout": notificationData["notificationLayout"],
        "largeIcon": notificationData["largeIcon"],
        "bigPicture": notificationData["bigPicture"],
        "showWhen": notificationData["channelKey"],
        "autoCancel": notificationData["autoCancel"],
        "privacy": notificationData["privacy"],
        "payload": {"secret": "Awesome Notifications Rocks!"}*/
      },
    };
    return data;
  }

  static int getRandomInt(int min, int max) {
    int randomNum = 0;

    final random = Random();
    int number = min + random.nextInt(max - min + 1);

    randomNum = number;

    return randomNum;
  }
}
