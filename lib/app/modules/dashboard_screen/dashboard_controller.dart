import 'package:e_messenger/app/modules/fee_screen/fee_controller.dart';
import 'package:e_messenger/app/modules/fee_screen/fee_screen.dart';
import 'package:e_messenger/app/modules/home_screen/home_controller.dart';
import 'package:e_messenger/app/modules/home_screen/home_screen.dart';
import 'package:e_messenger/app/modules/profile_screen/profile_controller.dart';
import 'package:e_messenger/app/modules/profile_screen/profile_screen.dart';
import 'package:e_messenger/app/modules/view_id_screen/view_id_screen.dart';
import 'package:e_messenger/app/response_model/profile_response/profile_response.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final HomeController homeController = Get.put(HomeController());
  final ProfileController profileController = Get.put(ProfileController());
  final FeeController feeController = Get.put(FeeController());
  var currentIndex = 0.obs;
  var showLoader = false.obs;
  RxList<ProfileData> profileDataList = <ProfileData>[].obs; //list for inbox data

  void changeTabIndex(int index) {
    currentIndex.value = index;
    switch (index) {
      case 0:
        homeController.getWelcomeMsgApi();
        homeController.getInboxMsgApi('getInboxMsgDetails/');
        update();
        break;
      case 1:
        profileController.getProfileDataApi();
        break;
      case 2:
        feeController.getFeeDataApi();
        break;
      case 3:
        profileController.getProfileDataApi();
        break;
      default:
        break;
    }
  }

  final List<Widget> screens = [
    HomeScreen(),
    ProfileScreen(),
    FeeScreen(),
    ViewIdScreen(),
  ];
}
