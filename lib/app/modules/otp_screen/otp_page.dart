import 'package:e_messenger/app/common_widgets/common_button.dart';
import 'package:e_messenger/app/modules/login_screen/login_controller.dart';
import 'package:e_messenger/app/modules/otp_screen/otp_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class OtpPage extends GetView<OtpController> {
  OtpPage({super.key});
  final LoginController controllerOtp = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          toolbarHeight: 80,
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: const Icon(
                    Icons.arrow_back_ios_sharp,
                    size: 18,
                    color: AppColors.Blue,
                  ))),
          title: Text(
            Strings.otp,
            style: AppFonts.PublicaSans.copyWith(fontWeight: FontWeight.w600, fontSize: 18, color: AppColors.DarkGrey),
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Center(
                  child: Image.asset(
                'assets/images/e_messenger_Icon.png',
                height: 140,
                width: 148,
              )),
              SizedBox(
                height: Get.height / 16,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Strings.enterOtp,
                    style: AppFonts.IbmPlexSans.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.DarkGrey),
                  ),
                  const SizedBox(
                    height: 13,
                  ),
                  Pinput(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    keyboardType: TextInputType.number,
                    controller: controller.otpController,
                    animationDuration: const Duration(milliseconds: 300),
                    closeKeyboardWhenCompleted: true,
                    defaultPinTheme: PinTheme(textStyle: AppFonts.IbmPlexSans.copyWith(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.DarkGrey), height: 48, decoration: BoxDecoration(borderRadius: BorderRadius.circular(38), border: Border.all(color: const Color(0xffE1E1E1)))),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Obx(() {
                    return CommonButton(
                      buttonColor: AppColors.Yellow,
                      textColor: AppColors.whiteShade,
                      onClick: () {
                        controller.verifyAndRegister();
                      },
                      buttonName: Strings.login,
                      width: double.maxFinite,
                      isLoading: controller.showLoader.value,
                    );
                  }),
                  SizedBox(
                    height: 15,
                  ),
                  InkWell(
                      onTap: () {
                        controllerOtp.loginApiCall();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Resend OTP",
                            style: AppFonts.IbmPlexSans.copyWith(fontSize: 16),
                          ),
                        ],
                      )),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
