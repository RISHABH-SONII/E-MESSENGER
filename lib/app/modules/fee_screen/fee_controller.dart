import 'dart:developer';

import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/fee_response/fee_response.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class FeeController extends GetxController {
  var showLoader = true.obs;
  RxList<FeeData> feeDataList = <FeeData>[].obs; //list for inbox data
  Student? studentDetail;
  var studentDOB = "".obs;
  @override
  void onInit() {
    super.onInit();
    getFeeDataApi();
  }

  // Api calling
  void getFeeDataApi() async {
    var mobileNo = await SecureStorage().readSecureData("mobile_no");
    var loginToken = await SecureStorage().readSecureData("token");
    var client = ApiClient();
    await client.getFeeDetails("$mobileNo", "Bearer $loginToken").then((value) {
      showLoader.value = false;
      if (value.status == true) {
        feeDataList.value = value.data!;
        studentDOB.value = studentDetail?.student_dob ?? "";
        print("feedata:: ${feeDataList}");
        update();
      } else {
        print("else state");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("Error: $error");
    });
  }

  Future<void> launchPaymentUrl({int? studentId, String? studentDOB, String? studentMAil}) async {
    log("student--------------${studentId}");
    log("student--------------${studentDOB}");
    log("student--------------${studentMAil}");
    final Uri url = Uri.parse('https://pay.actindore.com/payfees.php?payment_for=1&scholar_no=$studentId&birth_date=$studentDOB&email_id=$studentMAil');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
