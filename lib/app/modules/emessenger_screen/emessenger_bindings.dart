import 'package:get/get.dart';

import 'emessenger_controller.dart';

class EmessengerBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmessengerController());
  }
}
