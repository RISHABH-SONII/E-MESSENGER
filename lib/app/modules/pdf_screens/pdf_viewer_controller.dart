import 'package:get/get.dart';

class XpdfViewController extends GetxController {
  String? pdfFilePath = '';
  String? pdfFileType = '';

  @override
  void onInit() {
    super.onInit();
    // print("pdfUrl ${pdfFilePath}");
    print("pdfUrl ${pdfFileType}");
    if (Get.arguments != null) {
      pdfFilePath = Get.arguments['pdfUrl'];
      pdfFileType = Get.arguments['type'];
    }
    print("pdfUrl ${pdfFilePath}");
  }
}
