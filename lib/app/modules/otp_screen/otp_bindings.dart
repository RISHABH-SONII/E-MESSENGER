import 'package:e_messenger/app/modules/otp_screen/otp_controller.dart';
import 'package:get/get.dart';

class OtpBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OtpController());
  }
}
