import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

class NotificationsController {
  // ***************************************************************
  //    INITIALIZATIONS
  // ***************************************************************
  static Future<void> initializeLocalNotifications() async {
    await AwesomeNotifications().initialize(
        'resource://drawable/background',
        [
          NotificationChannel(channelGroupKey: 'basic_tests', channelKey: 'basic_channel', channelName: 'Basic notifications', channelDescription: 'Notification channel for basic tests', defaultColor: const Color(0xFF9D50DD), ledColor: Colors.white, importance: NotificationImportance.Max),
        ],
        channelGroups: [
          NotificationChannelGroup(channelGroupKey: 'basic_tests', channelGroupName: 'Basic tests'),
        ],
        debug: true);
  }
}
