import 'package:e_messenger/secure_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../networking/api_client.dart';
import '../../response_model/search_response/search_response.dart';

class SearchScreenController extends GetxController {
  TextEditingController searchController = TextEditingController();
  RxBool isLoading = false.obs;
  RxList<SearchData> searchList = <SearchData>[].obs;

  var selectedId = ''.obs;

  Future<void> fetchSearchResults(String query) async {
    isLoading.value = true;

    var mobileNo = await SecureStorage().readSecureData("mobile_no");
    var loginToken = await SecureStorage().readSecureData("token");

    try {
      var client = ApiClient();
      var response = await client.getSearchDetail(
        mobileNo,
        query,
        'Bearer $loginToken',
      );
      print("search screen api ${mobileNo}");
      print("search screen api ${query}");
      if (response.status == true) {
        searchList.value = response.data ?? [];
        isLoading.value = false;
      } else {
        searchList.clear();
        print('Failed to load search data: ${response.message}');
        isLoading.value = false;
      }
    } catch (e) {
      print('Error: $e');
      searchList.clear();
    } finally {
      isLoading.value = false;
    }
  }

  // Clear search list when text field is empty
  void clearSearch() {
    searchList.clear();
    update(); // Update UI to reflect changes
  }
}
