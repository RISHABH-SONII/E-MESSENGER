import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:e_messenger/app/common_widgets/login_dialog.dart';
import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/routes/app_pages.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

class LoginController extends GetxController {
  var showLoader = false.obs;
  String? ipAddress;
  String? mobileVersion;
  String? platform;
  String? appVersion;

  TextEditingController numberController = TextEditingController();
  RxBool isBlur = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getAppAndDeviceDetails();
  }

  // for device and mobile ip info
  Future<void> getAppAndDeviceDetails() async {
    // Get Mobile Version and Platform
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      mobileVersion = androidInfo.version.release; // Android version
      platform = "Android";
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      mobileVersion = iosInfo.systemVersion; // iOS version
      platform = "iOS";
    }

    // Get IP Address
    try {
      final response = await http.get(Uri.parse('https://api64.ipify.org?format=json'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        ipAddress = data['ip'];
      }
    } catch (e) {
      print('Error getting IP address: $e');
    }

    // Get App Version
    final packageInfo = await PackageInfo.fromPlatform();
    appVersion = packageInfo.version;

    // Store the details in variables
    print('App Version: $appVersion');
    print('Platform: $platform');
    print('Mobile Version: $mobileVersion');
    print('IP Address: $ipAddress');

    // You can store these values in a map or individual variables for further use
    final deviceDetails = {
      "appVersion": appVersion,
      "platform": platform,
      "mobileVersion": mobileVersion,
      "ipAddress": ipAddress,
    };

    print('Device Details: $deviceDetails');
  }

  /// Verify and Login Validation
  Future<void> verifyAndRegister() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    if (numberController.text.isEmpty) {
      loginDialog("Alert", "Please enter 10 digit number", AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
    } else if (numberController.text.length < 10) {
      loginDialog('Alert', 'Please enter 10 digit number', AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
    } else {
      // Proceed with registration or other logic
      //Get.toNamed(Routes.otp);

      loginApiCall();
    }
  }

  void loginApiCall() async {
    showLoader.value = true;
    final client = ApiClient();
    Map<String, String> data = {
      "mobile_no": numberController.text,
    };
    await client.loginApi(data).then((value) async {
      showLoader.value = false;
      if (value.status == true) {
        await SecureStorage().writeSecureData("mobile_no", numberController.text);
        Get.toNamed(Routes.otp, arguments: {"mobile_no": numberController.text, "otp": value.otp, "ipAddress": ipAddress, "appVersion": appVersion, "mobile_platform": platform});
        MyUtils.showToast(message: "${value.message}");
        // MyUtils.showToast(message: "${value.otp}");
      } else {
        loginDialog('Alert', '${value.message}', AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("In Catch error ${stackTrace}");
      print("In Catch error ${error}");
    });
  }
}
