import 'package:e_messenger/app/common_widgets/common_button.dart';
import 'package:e_messenger/app/common_widgets/common_textfield.dart';
import 'package:e_messenger/app/modules/login_screen/login_controller.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          centerTitle: true,
          toolbarHeight: 100,
          backgroundColor: Colors.white,
          title: Text(
            Strings.login,
            style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600, fontSize: 18, color: AppColors.DarkGrey),
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///TEXT COLUMN
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: Get.height / 12,
                  ),
                  Text(
                    Strings.welcome,
                    style: AppFonts.IbmPlexSans.copyWith(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.Blue),
                  ),
                  Text(Strings.hiLanguage, style: AppFonts.IbmPlexSans.copyWith(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.greyShade)),
                ],
              ),
          
              SizedBox(
                height: Get.height / 13,
              ),
          
              Text(
                Strings.registerMbl,
                style: AppFonts.IbmPlexSans.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.DarkGrey),
              ),
          
              const SizedBox(
                height: 5,
              ),
          
              CommonTextFieldWidget(
                  hint: Strings.enterMbl,
                  keyboardType: TextInputType.number,
                  obscureText: false,
                  maxLength: 10,
                  controller: controller.numberController,
                  onChanged: (value) {
                    print('$value');
                  },
                  validator: (p0) {}),
          
              const SizedBox(
                height: 10,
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
            ],
          ),
        ),
      ),
    );
  }
}
