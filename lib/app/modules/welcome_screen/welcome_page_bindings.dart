import 'package:e_messenger/app/modules/welcome_screen/welcome_page_controller.dart';
import 'package:get/get.dart';

class WelcomePageBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WelcomePageController());
  }
}
