import 'package:e_messenger/app/modules/view_id_screen/view_id_controller.dart';
import 'package:get/get.dart';

class ViewIDBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ViewIdController());
  }
}
