import 'package:e_messenger/app/modules/image_preview_screen/image_preview_controller.dart';
import 'package:get/get.dart';

class ImagePreviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ImagePreviewController());
  }
}
