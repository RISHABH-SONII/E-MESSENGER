import 'package:e_messenger/app/modules/video_show_screen/video_show_controller.dart';
import 'package:get/get.dart';

class VideoShowBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => VideoShowController());
  }
}
