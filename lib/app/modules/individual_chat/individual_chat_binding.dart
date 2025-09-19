import 'package:e_messenger/app/modules/chat_screen/chat_controller.dart';
import 'package:get/get.dart';
class IndividualChatBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ChatController());
  }
}