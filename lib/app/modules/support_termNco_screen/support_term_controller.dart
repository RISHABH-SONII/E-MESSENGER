import 'package:get/get.dart';

class SupportTermController extends GetxController {
  late String title;
  late String content;

  @override
  void onInit() {
    super.onInit();
    // Fetch the arguments from Get.arguments
    final Map<String, dynamic> args = Get.arguments as Map<String, dynamic>;
    title = args['title'] ?? 'Details';
    content = args['content'] ?? '';
  }
}
