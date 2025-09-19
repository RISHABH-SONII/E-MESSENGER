import 'package:e_messenger/app/modules/fee_screen/fee_controller.dart';
import 'package:get/get.dart';

class FeeBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => FeeController());
  }
}
