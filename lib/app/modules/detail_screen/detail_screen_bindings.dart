import 'package:e_messenger/app/modules/detail_screen/detail_screen_controller.dart';
import 'package:get/get.dart';

class DetailScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailScreenController>(() => DetailScreenController());
  }
}
