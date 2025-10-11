import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SupportController extends GetxController {
  TextEditingController queryController = TextEditingController();
  var showLoader = false.obs;

  //api calling
  void supportSendApi() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    var loginToken = await SecureStorage().readSecureData("token");
    var parentID = await SecureStorage().readSecureData("parentId");
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    print("parent id----${parentID.runtimeType}");
    print("logintoken id----${loginToken}");

    showLoader.value = true;
    final client = ApiClient();
    String currentDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    print("currentDAte===${currentDate}");

    Map<String, dynamic> data = {
      "parent_id": mobileNo, // in student id parent id is used which i am getting in otp veify api note;- parent id are diffrent in ther apis for other students
      "description": queryController.text,
      "status": 1,
      "remark": "",
      "added_date": currentDate
    };
    await client.sendSupport(data, "Bearer $loginToken").then((value) async {
      showLoader.value = false;
      if (value.response.statusCode == 201) {
        MyUtils.showToast(message: "Feeback send successfully");
        print("description----${queryController.text}");
        Get.back();
      } else {
        print("else data of support send api");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("In Catch error ${stackTrace}");
      print("In Catch error ${error}");
    });
  }
}
