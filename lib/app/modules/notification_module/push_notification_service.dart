import 'dart:math';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'notifications_utils.dart';

class PushNotificationService {
  // Set to track processed message IDs to prevent duplicates
  static final Set<String> _processedMessageIds = <String>{};
  static Future backgroundHandler(RemoteMessage message) async {
    print('onBackground Handler ${message.messageId}');
    print('Background message data: ${message.data}');

    // Check if this message has already been processed
    if (message.messageId != null &&
        _processedMessageIds.contains(message.messageId)) {
      print(
          'Background: Message ${message.messageId} already processed, skipping');
      return;
    }

    try {
      if (message.data.isNotEmpty) {
        // Mark this message as processed
        if (message.messageId != null) {
          _processedMessageIds.add(message.messageId!);
        }

        var data = convertPayloadData(message.data);
        print('Background converted notification data: $data');
        NotificationUtils.showNotificationFromJson(data);
      }
    } catch (e) {
      print('Error in backgroundHandler: ${e.toString()}');
    }
  }

  static Future onMessageHandler(RemoteMessage message) async {
    print("OnEventFire");
    print('onMessageHandler Handler ${message.messageId}');
    print('Message data: ${message.data}');

    // Check if this message has already been processed
    if (message.messageId != null &&
        _processedMessageIds.contains(message.messageId)) {
      print(
          'Foreground: Message ${message.messageId} already processed, skipping');
      return;
    }

    try {
      if (message.data.isNotEmpty) {
        // Mark this message as processed
        if (message.messageId != null) {
          _processedMessageIds.add(message.messageId!);
        }

        var data = convertPayloadData(message.data);
        print('Converted notification data: $data');

        NotificationUtils.showNotificationFromJson(data);
      }
    } catch (e) {
      print('Error in onMessageHandler: ${e.toString()}');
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

  static void sendTestNotification() {
    var data = {
      "title": "test 501",
      "body": "Your Notification Body",
      "channelKey": "basic_channel"
    };

    var mData = convertPayloadData(data);

    NotificationUtils.showNotificationFromJson(mData);
  }

  static Map<String, dynamic> convertPayloadData(notificationData) {
    var ranNum = getRandomInt(1, 5000);

    // Get the original channel key and transform it
    String originalChannelKey =
        notificationData["channelKey"] ?? "basic_channel";
    String finalChannelKey = (originalChannelKey == "default_channel")
        ? "basic_channel"
        : originalChannelKey;

    print(
        'Channel key transformation: $originalChannelKey -> $finalChannelKey');

    var data = {
      "content": {
        "id": ranNum,
        "channelKey": finalChannelKey,
        "title": notificationData["title"] ?? "Notification",
        "body": notificationData["body"] ?? "You have a new message",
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

  // Method to clear old message IDs to prevent memory leaks
  // Call this periodically or when the app starts
  static void clearProcessedMessages() {
    _processedMessageIds.clear();
    print('Cleared processed message IDs');
  }

  // Method to get the count of processed messages (for debugging)
  static int getProcessedMessageCount() {
    return _processedMessageIds.length;
  }
}
