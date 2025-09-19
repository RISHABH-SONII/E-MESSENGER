import 'package:e_messenger/app/modules/splash_screen/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<SplashScreenController> {
  SplashScreen({super.key});
  @override
  SplashScreenController controller = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    print("splash screen");
    return Scaffold(
      body: Image.asset(
            'assets/images/Splash.png',
            fit: BoxFit.cover,
            height: Get.height,
            width: Get.width,
          ),


    );
  }
}
