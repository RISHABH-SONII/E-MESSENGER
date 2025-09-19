import 'package:e_messenger/app/modules/pdf_screens/pdf_viewer_controller.dart';
import 'package:get/get.dart';

class PdfBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => XpdfViewController());
  }
}
