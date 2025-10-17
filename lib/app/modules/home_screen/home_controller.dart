import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/inbox_homeSc_response/inbox_home_response.dart';
import 'package:e_messenger/app/response_model/welcome_msg_response/welcome_msg_response.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

enum FilterType { inbox, lastDay, seen, starred }

class HomeController extends GetxController {
  // State variables
  final RxList<Data> inboxList = <Data>[].obs;
  final RxList<Data> lastDayList = <Data>[].obs;
  final RxList<Data> seenList = <Data>[].obs;
  final RxList<Data> starredList = <Data>[].obs;
  final Rx<FilterType> currentFilter = FilterType.inbox.obs;
  final RxBool showLoader = true.obs;
  final RxString selectedId = ''.obs;

  // Controllers
  final TextEditingController searchController = TextEditingController();
  final RefreshController refreshController = RefreshController(initialRefresh: false);

  // API data
  final HomeWelcomeMsgData welcomeMsgData = HomeWelcomeMsgData();
  final RxList<CategoryDetail> categoryDetailList = <CategoryDetail>[].obs;
  final RxList<NoticeMsg> noticeMsgList = <NoticeMsg>[].obs;
  final RxList<WelcomeMsg> welcomeMsgList = <WelcomeMsg>[].obs;
  List<AppScrollerMsg>? appScrollerList;

  // User data
  final RxString studentEmail = ''.obs;
  final RxString studentDOB = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await Future.delayed(const Duration(milliseconds: 100));
    await getWelcomeMsgApi();
    await getInboxMsgApi('getInboxMsgDetails/');
    update();
  }

  RxList<Data> get currentList {
    switch (currentFilter.value) {
      case FilterType.inbox:
        return inboxList;
      case FilterType.lastDay:
        return lastDayList;
      case FilterType.seen:
        return seenList;
      case FilterType.starred:
        return starredList;
    }
  }

  String formatDate(String dateString) {
    if (dateString.isEmpty) return "";
    try {
      DateTime utcDate = DateTime.parse(dateString);
      DateTime localDate = utcDate.toLocal(); // Convert to local time

      return DateFormat('dd-MMM-yyyy hh:mm a')
          .format(localDate); // Format in desired pattern
    } catch (e) {
      print("Date parsing error: $e");
      return "";
    }
  }

  void handleTabChange(int index) {
    switch (index) {
      case 0:
        currentList.value = [];
        currentFilter.value = FilterType.inbox;
        getInboxMsgApi("getInboxMsgDetails/");
        update();
        break;
      case 1:
        currentList.value = [];
        currentFilter.value = FilterType.lastDay;
        getInboxMsgApi("getLastdayMsgDetails/");
        update();
        break;
      case 2:
        currentList.value = [];
        currentFilter.value = FilterType.seen;
        getInboxMsgApi("getSeenMsgDetails/");
        update();
        break;
      case 3:
        currentList.value = [];
        currentFilter.value = FilterType.starred;
        getInboxMsgApi("getStaredMsgDetails/");
        update();
        break;
    }
  }

  Future<void> getWelcomeMsgApi() async {
    if (!await MyUtils.checkInternetConnectivity()) return;

    try {
      final loginToken = await SecureStorage().readSecureData("token");
      final schName = await SecureStorage().readSecureData("scName");
      final moNo = await SecureStorage().readSecureData("moNo");

      final response =
          await ApiClient().getWelcomeMsgDataApi(schName, moNo, "Bearer $loginToken");

      if (response.status == true) {
        welcomeMsgList.value = response.data?.welcomeMsg ?? [];
        categoryDetailList.value = response.data?.categoryDetail ?? [];
        noticeMsgList.value = response.data?.noticeMsg ?? [];
        appScrollerList = response.data?.appScrollerMsg ?? [];
      } else {
        Get.snackbar("Error", response.message ?? "Failed to load data");
      }
    } catch (error) {
      Get.snackbar("Error", "Failed to load welcome message");
    }
  }

  Future<void> getInboxMsgApi(String path) async {
    if (!await MyUtils.checkInternetConnectivity()) return;

    showLoader.value = true;

    try {
      final mobileNo = await SecureStorage().readSecureData("mobile_no");
      final loginToken = await SecureStorage().readSecureData("token");

      final response =
          await ApiClient().getInboxMsgApi("$path$mobileNo", "Bearer $loginToken");

      if (response.status == true) {
        _updateFilteredList(response.data ?? []);
      } else {
        _clearCurrentList();
      }
    } catch (error) {
      _clearCurrentList();
    } finally {
      showLoader.value = false;
    }
  }

  void _updateFilteredList(List<Data> data) {
    switch (currentFilter.value) {
      case FilterType.inbox:
        currentList.value = [];
        inboxList.value = data;
        break;
      case FilterType.lastDay:
        currentList.value = [];
        lastDayList.value = data;
        break;
      case FilterType.seen:
        currentList.value = [];
        seenList.value = data;
        break;
      case FilterType.starred:

        starredList.value = data;
        break;
    }
  }

  void _clearCurrentList() {
    switch (currentFilter.value) {
      case FilterType.inbox:
        inboxList.clear();
        break;
      case FilterType.lastDay:
        lastDayList.clear();
        break;
      case FilterType.seen:
        seenList.clear();
        break;
      case FilterType.starred:
        starredList.clear();
        break;
    }
  }

  Future<void> updateStarredMsgApi(String messageId, int starValue) async {
    if (!await MyUtils.checkInternetConnectivity()) return;

    try {
      final loginToken = await SecureStorage().readSecureData("token");
      final response = await ApiClient().updateStarredMsg(
        messageId,
        {"star_status": starValue.toString()},
        "Bearer $loginToken",
      );

      if (response.status == true) {
        print("calling star api");
        if(starValue == 0){
          getInboxMsgApi("getStaredMsgDetails/");
        }else if(starValue == 1){
          getInboxMsgApi("getSeenMsgDetails/");
        }

      } else {
        Get.snackbar("Error", response.message ?? "Failed to update star status");
      }
    } catch (error) {
      Get.snackbar("Error", "Failed to update star status");
    }
  }

  void refreshCurrentTab() {
    switch (currentFilter.value) {
      case FilterType.inbox:
        currentList.value = [];
        getInboxMsgApi("getInboxMsgDetails/");
        break;
      case FilterType.lastDay:
        currentList.value = [];
        getInboxMsgApi("getLastdayMsgDetails/");
        break;
      case FilterType.seen:
        currentList.value = [];
        getInboxMsgApi("getSeenMsgDetails/");
        break;
      case FilterType.starred:
        currentList.value = [];
        getInboxMsgApi("getStaredMsgDetails/");
        break;
    }
  }
}
