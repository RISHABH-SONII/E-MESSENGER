import 'package:get/get.dart';

class WebViewScreenController extends GetxController {
/*  String webUrl = "";
  String title = "";
  @override
  void onInit() {
    // TODO: implement onInit
    webUrl = Get.arguments["webUrl"] ?? "";
    title = Get.arguments['title'] ?? "";
    print("$webUrl");
    // setupWebView(webUrl);
    super.onInit();
  }*/

  String content = "";
  String title = "";
  @override
  void onInit() {
    // TODO: implement onInit

    title = Get.arguments['title'] ?? 'Details';
    content = Get.arguments['content'] ?? '';
    print("$content");
    print("$title");
    // setupWebView(webUrl);
    super.onInit();
  }
}
