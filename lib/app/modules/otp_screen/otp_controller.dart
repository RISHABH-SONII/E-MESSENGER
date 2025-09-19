import 'package:e_messenger/app/common_widgets/otpDialog.dart';
import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes/app_pages.dart';

class OtpController extends GetxController {
  var showLoader = false.obs;
  var number;
  var otp;
  // Variables to store the details

  var ipAddress;
  var platform;
  var appVersion;
  TextEditingController otpController = TextEditingController();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    number = Get.arguments["mobile_no"];
    otp = Get.arguments["otp"];
    ipAddress = Get.arguments["ipAddress"];
    appVersion = Get.arguments["appVersion"];
    platform = Get.arguments["mobile_platform"];
  }

  /// Verify and Register Validations
  Future<void> verifyAndRegister() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    String otp = otpController.text;
    if (otpController.text.isEmpty) {
      otpDialog("Alert", "Enter correct OTP", AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
    } else if (otpController.text.length < 4) {
      otpDialog('Alert', 'Enter correct OTP', AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
    } else if (!RegExp(r'^\d+$').hasMatch(otp)) {
      otpDialog('Alert', 'Enter correct OTP', AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
    } else {
      // Proceed with registration or other logic
      // Get.offAllNamed(Routes.welcomePage);
      otpVerifyApi();
    }
  }

  void otpVerifyApi() async {
    showLoader.value = true;
    final client = ApiClient();
    print("---IP ADDRESS--- ${ipAddress.runtimeType}");
    print("---IP ADDRESS--- ${ipAddress}");
    // print("---MOBILEVERSION--- ${mobileVersion.runtimeType}");
    // print("---MOBILEVERSION--- ${mobileVersion}");
    print("---AppVersion--- ${appVersion.runtimeType}");
    print("---AppVersion--- ${appVersion}");
    print("---PLATEFORM --- ${platform}");
    print("---PLATEFORM --- ${platform.runtimeType}");
    String? myFcmToken = await SecureStorage().readSecureData('fcmToken');
    print("my fcm token ${myFcmToken}");
    Map<String, String> data = {"mobile_no": number, "otp": otpController.text, "mobile_uuid": ipAddress, "mobile_info": appVersion, "mobile_platform": platform, "fcm_token": myFcmToken.toString()};
    await client.otpVerifyApi(data).then((value) async {
      showLoader.value = false;
      if (value.status == true) {
        await SecureStorage().writeSecureData("isLogin", "true");
        await SecureStorage().writeSecureData("token", value.token.toString());
        await SecureStorage().writeSecureData("scName", value.user!.sch_short_nm.toString());
        await SecureStorage().writeSecureData("moNo", value.user!.mobile_no.toString());
        await SecureStorage().writeSecureData("parentId", value.user!.parents_id.toString());
        print("token${value.token}");
        print("token----====${value.user?.parents_id}");
        print("School name otp controller ===${value.user?.sch_short_nm}");
        if (value.user?.parents_id == 0) {
          Get.offNamed(Routes.welcomePage, arguments: {"schoolName": value.user?.sch_short_nm, "parentIDD": value.user?.parents_id});
          print("arguments ::: sn: ${value.user?.sch_short_nm} , parentId ::: ${value.user?.parents_id}");
        } else {
          Get.offAllNamed(
            Routes.welcomePage,
          );
        }
      } else {
        otpDialog('Alert', '${value.message}', AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.DarkGrey), AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.normal, fontSize: 14, color: AppColors.DarkGrey));
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("In Catch error ${stackTrace}");
      print("In Catch error ${error}");
    });
  }
}
