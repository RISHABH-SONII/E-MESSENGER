import 'package:e_messenger/app/modules/search_screen/search_controller.dart';
import 'package:e_messenger/app/routes/app_pages.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  final controller = Get.put(SearchScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Search bar with back button and search icon
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0, top: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 18.0),
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.75,
                    child: Padding(
                      padding: EdgeInsets.only(left: 9.0),
                      child: TextFormField(
                        controller: controller.searchController,
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        ),
                        onChanged: (value) {
                          if (value.length >= 3) {
                            // Fetch search results when input is 3 or more characters
                            controller.fetchSearchResults(value);
                          } else if (value.isEmpty) {
                            // Clear search results when the text field is cleared
                            controller.clearSearch();
                          }
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: GestureDetector(onTap: () {}, child: Icon(Icons.search)),
                  ),
                ],
              ),
            ),

            // Displaying the loading indicator or the search results
            Expanded(
              child: Obx(() {
                // Show loading indicator when data is being fetched
                if (controller.isLoading.value) {
                  return Center(
                    child: CupertinoActivityIndicator(
                      radius: 24,
                      color: Colors.red,
                    ),
                  );
                }

                // If search list is empty after data fetched
                if (controller.searchList.isEmpty) {
                  return Center(
                    child: Text(
                      controller.searchController.text.isNotEmpty ? 'No data found' : '', // No message when the search hasn't started yet
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  );
                }

                // Show search results
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.searchList.length,
                  itemBuilder: (context, index) {
                    final message = controller.searchList[index];
                    DateTime createdAtDate = DateTime.parse(message.msg_mst!.createdAt.toString());
                    String formattedDate = DateFormat('dd-MMM-yy').format(createdAtDate);
                    DateTime showUptoDate = DateTime.parse(message.msg_mst!.show_upto.toString());
                    String formattedDateTime = DateFormat('dd-MMM-yyyy HH:mm:ss').format(showUptoDate);
                    return buildMessageCard(
                      scholorNo: message.scholar_no ?? "",
                      studentMainId: message.student?.student_main_id ?? 0,
                      studentNumber: message.student?.student_number ?? 0,
                      sendedMsgId: message.sended_msg_id.toString(),
                      msgId: message.msg_id.toString(),
                      name: message.student?.student_name ?? "",
                      date: formattedDate,
                      title: message.msg_mst!.subject_text ?? "",
                      showUpto: formattedDateTime,
                      idColor: Color(int.parse(message.student?.color?.replaceFirst('#', '0xff') ?? "0xFFFF49AE")),
                      nameColor: Colors.white,
                      // hasCommentIcon: message.msg_mst!.is_reply_type,
                      // onStarPressed: () {
                      //   var starValue = message.is_starred == 1 ? 0 : 1;
                      //   //controller.updateStarredMsgApi(message.sended_msg_id.toString(), starValue);
                      //   //controller.toggleStar(message.sended_msg_id.toString());
                      // },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // Widget to build each message card
  Widget buildMessageCard({
    required int studentNumber,
    required int studentMainId,
    required String msgId,
    required String sendedMsgId,
    required String name,
    required String date,
    required String title,
    required String showUpto,
    int? hasCommentIcon,
    String? scholorNo,
    required Color idColor,
    required Color nameColor,
    int? isStarred,
    //required VoidCallback onStarPressed,
  }) {
    return Obx(() {
      bool isSelected = controller.selectedId.value == sendedMsgId;

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: GestureDetector(
          onTap: () {
            controller.selectedId.value = sendedMsgId;
            print(" search screen sended msg Id---- ${sendedMsgId}");
            // if (hasCommentIcon == 1) {
            //   Get.toNamed(Routes.chatScreen);
            // } else {
            Get.toNamed(Routes.detailScreen, arguments: {
              'msgId': msgId,
              'sendedMsgId': sendedMsgId,
              'stuName': name,
              'studentNumber': studentNumber,
              'studentMainId': studentMainId,
              'scholorNo': scholorNo,
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? idColor.withOpacity(0.4) : Colors.grey.shade200,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 12, right: 12, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: idColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(4),
                                bottomLeft: Radius.circular(4),
                                bottomRight: Radius.circular(4),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                "$studentNumber",
                                style: AppFonts.IbmPlexSans.copyWith(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            " $name",
                            style: AppFonts.IbmPlexSans.copyWith(fontSize: 16, color: idColor, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: Colors.pink,
                            size: 14,
                          ),
                          SizedBox(width: 4),
                          Text(
                            date,
                            style: AppFonts.IbmPlexSans.copyWith(fontSize: 15, color: AppColors.grey, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    title,
                    style: AppFonts.IbmPlexSans.copyWith(fontSize: 16, color: AppColors.Blue, fontWeight: FontWeight.w600),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Show Upto: $showUpto',
                          style: AppFonts.PublicaSans.copyWith(fontSize: 15, color: AppColors.grey, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
