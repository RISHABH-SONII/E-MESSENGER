import 'dart:io';

import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class MyUtils {
  // for internet connection
  static Future<bool> checkInternetConnectivity() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        print('connected');
        return true;
      }
    } on SocketException catch (_) {
      showNoInternetDialog();
      print('not connected');
      return false;
    }
    return false;
  }

  static void showNoInternetDialog() {
    Get.defaultDialog(
      backgroundColor: Colors.white,
      title: "No Connection",
      titleStyle: AppFonts.IbmPlexSans.copyWith(
        color: Colors.red, // Custom title color
        fontSize: 18, // Custom title font size
        fontWeight: FontWeight.bold,
      ),
      middleText: "Please check your internet connectivity and try again.",
      middleTextStyle: AppFonts.IbmPlexSans.copyWith(color: AppColors.grey),
      confirm: ElevatedButton(
        onPressed: () {
          Get.back(); // Close the dialog
        },
        child: Text(
          'OK',
          style: AppFonts.IbmPlexSans.copyWith(color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.Yellow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 5,
          minimumSize: Size(20, 40),
        ),
      ),
    );
  }

  // toast
  static void showToast({
    required String message,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Toast toastLength = Toast.LENGTH_SHORT,
    Color backgroundColor = Colors.black,
    Color textColor = Colors.white,
    double fontSize = 16.0,
    double padding = 16.0,
    BorderRadius borderRadius = BorderRadius.zero,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength,
      gravity: gravity,
      timeInSecForIosWeb: 1,
      backgroundColor: AppColors.grey,
      textColor: textColor,
      fontSize: fontSize,
    );
  }
}
