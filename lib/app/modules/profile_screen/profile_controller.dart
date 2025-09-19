import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/profile_response/profile_response.dart';
import 'package:e_messenger/app/response_model/support_response/support_response.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  var showLoader = false.obs;

  // var selectedIndex = 0.obs;
  SupportData? supportData;
  RxList<ProfileData> profileDataList =
      <ProfileData>[].obs; //list for inbox data\
  RxList<SchoolData> schoolDataList = <SchoolData>[].obs; //list for inbox data\
  var supportDetail = "".obs;
  var termCondition = "".obs;

  // var schoolList = <School>[].obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getProfileDataApi();
    supportNTerm();
    //fetchSchoolData();
    update();
  }

  // Api calling
  void getProfileDataApi() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    var mobileNo = await SecureStorage().readSecureData("mobile_no");
    var loginToken = await SecureStorage().readSecureData("token");
    var client = ApiClient();
    showLoader.value = false;

    await client.getProfileIDs("$mobileNo", "Bearer $loginToken").then((value) {
      showLoader.value = false;
      if (value.status == true) {
        profileDataList.value = value.data!;
        schoolDataList.value = value.schools!;
        for (final profile in profileDataList) {
          print('''
  Profile Details:
  - Name: ${profile.student_name}
  - ID: ${profile.student_main_id}
  - Email: ${profile.student_email}
  ''');
        }
        update();
      } else {
        print("else state");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("Error: $error");
    });
  }

  void supportNTerm() async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    var loginToken = await SecureStorage().readSecureData("token");

    var client = ApiClient();
    showLoader.value = false;

    await client.supportTermApi("Bearer $loginToken").then((value) {
      showLoader.value = false;
      if (value.status == true) {
        supportData = value.data!;
        print("support TERM DAta${supportData}");
        update();
      } else {
        print("else state");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("Error: $error");
    });
  }

  void updateStatusStudent({
    int? studentMainId,
    int? status,
  }) async {
    showLoader.value = true;
    var loginToken = await SecureStorage().readSecureData("token");
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    final client = ApiClient();
    Map<String, dynamic> data = {
      "mobile": mobileNo,
      "student_main_id": studentMainId,
      "status": status,
    };
    print("mobile number ${mobileNo}");
    print("mobile number ${studentMainId}");
    print("mobile number ${status}");
    await client
        .updateStudentStatusApi(data, "Bearer $loginToken")
        .then((value) async {
      if (value.status == true) {
        print("Api run successfull ");
        getProfileDataApi();
      } else {
        print("mddd");
      }
    });
    //     .onError((error, stackTrace) {
    //   showLoader.value = false;
    //   print("In Catch error ${stackTrace}");
    //   print("In Catch error ${error}");
    // });
  }
}
