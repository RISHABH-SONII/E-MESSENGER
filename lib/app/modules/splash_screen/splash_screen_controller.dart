import 'package:e_messenger/app/routes/app_pages.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  void onInit() {
    super.onInit();
    navigateToNextScreen();
  }

  /// SPLASH SHOW TIME
  Future<void> navigateToNextScreen() async {
    await Future.delayed(Duration(seconds: 5));
    String? login = await SecureStorage().readSecureData('token');
    String initialRoute = (login != null && login.isNotEmpty) ? Routes.welcomePage : Routes.login;
    Get.offNamed(initialRoute);
  }
}
