import 'package:e_messenger/app/modules/search_screen/search_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class SearchBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> SearchScreenController());
    // TODO: implement dependencies
  }

}