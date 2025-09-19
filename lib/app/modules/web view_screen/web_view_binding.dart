import 'package:e_messenger/app/modules/web%20view_screen/web_view_controller.dart';
import 'package:get/get.dart';

class WebViewBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => WebViewScreenController());
  }
}
