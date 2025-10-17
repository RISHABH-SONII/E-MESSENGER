import 'package:e_messenger/app/modules/home_screen/home_controller.dart';
import 'package:e_messenger/app/modules/search_screen/search_screen.dart';
import 'package:e_messenger/app/response_model/inbox_homeSc_response/inbox_home_response.dart';
import 'package:e_messenger/app/routes/app_pages.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:e_messenger/app/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:marquee/marquee.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final HomeController controller = Get.put(HomeController());

  // Refresh controllers for each tab
  final RefreshController _inboxRefreshController = RefreshController();
  final RefreshController _lastDayRefreshController = RefreshController();
  final RefreshController _seenRefreshController = RefreshController();
  final RefreshController _starredRefreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Builder(
        builder: (context) {
          final tabController = DefaultTabController.of(context);
          tabController.addListener(() {
            if (!tabController.indexIsChanging) {
              controller.handleTabChange(tabController.index);
            }
          });

          return Scaffold(
            body: Column(
              children: [
                _buildHeaderSection(),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildTabContent(
                        controller,
                        _inboxRefreshController,
                        FilterType.inbox,
                        () => controller.getInboxMsgApi("getInboxMsgDetails/"),
                      ),
                      _buildTabContent(
                        controller,
                        _lastDayRefreshController,
                        FilterType.lastDay,
                        () => controller.getInboxMsgApi("getLastdayMsgDetails/"),
                      ),
                      _buildTabContent(
                        controller,
                        _seenRefreshController,
                        FilterType.seen,
                        () => controller.getInboxMsgApi("getSeenMsgDetails/"),
                      ),
                      _buildTabContent(
                        controller,
                        _starredRefreshController,
                        FilterType.starred,
                        () => controller.getInboxMsgApi("getStaredMsgDetails/"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.asset(
            'assets/images/background.png',
            fit: BoxFit.fill,
          ),
        ),
        Container(
          color: AppColors.blue.withOpacity(0.8),
          child: Column(
            children: [
              const SizedBox(height: 40),
              _buildAppBar(),
              const SizedBox(height: 5),
              Container(
                color: Colors.grey.withOpacity(0.4),
                height: 1,
              ),
              const SizedBox(height: 5),
              _buildNoticeMessage(),
              const SizedBox(height: 5),
              _buildMarqueeText(),
              const SizedBox(height: 7),
              _buildTabBar(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/images/e_messenger_updated_logo.png',
                height: 40,
                width: 40,
              ),
              const SizedBox(width: 5),
              const Text(
                "eMessenger",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.search, size: 30, color: Colors.white),
            onPressed: () => Get.to(SearchScreen()),
          ),
        ],
      ),
    );
  }

  Widget _buildNoticeMessage() {
    return Obx(() {
      if (controller.noticeMsgList.isEmpty) return Container();

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.5),
        child: Row(
          children: [
            Expanded(
              child: Text(
                controller.noticeMsgList[0].noticeMsg ?? '',
                maxLines: 1,
                style: AppFonts.IbmPlexSans.copyWith(
                  fontSize: 14.3,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildMarqueeText() {
    return GetBuilder<HomeController>(
      builder: (controller) {
        final text = controller.appScrollerList?.firstOrNull?.detail ?? '';
        final marqueeText = text.length < 50
            ? "$text                                                                         "
            : text;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Container(
            height: 25,
            decoration: BoxDecoration(
              color: AppColors.PurpleSecond,
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: controller.appScrollerList?.isNotEmpty ?? false
                ? Marquee(
                    text: marqueeText,
                    blankSpace: 10,
                    style: AppFonts.IbmPlexSans.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  )
                : Container(),
          ),
        );
      },
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: TabBar(
        indicatorPadding: const EdgeInsets.all(5.0),
        labelColor: Colors.white,
        unselectedLabelColor: AppColors.Blue,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: AppColors.Red,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelStyle: AppFonts.IbmPlexSans.copyWith(fontSize: 15),
        unselectedLabelStyle: AppFonts.IbmPlexSans.copyWith(fontSize: 15),
        tabs: [
          Tab(text: Strings.inbox),
          Tab(text: Strings.lastday),
          Tab(text: Strings.seen),
          Tab(text: Strings.starred),
        ],
        onTap: (index) => controller.handleTabChange(index),
      ),
    );
  }

  Widget _buildTabContent(
    HomeController controller,
    RefreshController refreshController,
    FilterType filterType,
    Future<void> Function() onRefresh,
  ) {
    return GetBuilder<HomeController>(
      builder: (ctrl) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (ctrl.currentFilter.value != filterType) {
            ctrl.currentFilter.value = filterType;
            print("filter print ::: $filterType");
          }
        });

        return SmartRefresher(
          controller: refreshController,
          enablePullDown: true,
          onRefresh: () async {
            await onRefresh();
            refreshController.refreshCompleted();
          },
          header: const MaterialClassicHeader(
            color: Colors.blueAccent,
            backgroundColor: Colors.white,
          ),
          child: _buildMessageList(),
        );
      },
    );
  }

  Widget _buildMessageList() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Obx(() {
            // if (controller.showLoader.value) {
            //   return const Center(
            //     child: CircularProgressIndicator(
            //       color: Colors.pink,
            //       backgroundColor: Colors.white,
            //     ),
            //   );
            // }

            if (controller.currentList.isEmpty) {
              return const Center(
                child: Text("No record available"),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: controller.currentList.length,
              itemBuilder: (context, groupIndex) {
                final group = controller.currentList[groupIndex];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionHeader(group.msgGroupName ?? "No Group Name"),
                    ...group.subgroups?.map((subgroup) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionSubHeader(subgroup.msgSgroupName ?? "No Subgroup Name"),
                          if (subgroup.messages != null)
                            ...subgroup.messages!.map((msg) => _buildMessageCard(msg))
                        ],
                      );
                    }) ?? [],

                    // ...group.subgroups!.map((subgroup) {
                    //   return Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       _buildSectionSubHeader(
                    //           subgroup.msgSgroupName ?? "No Subgroup Name"),
                    //       ...?(subgroup.messages?.map((msg) => _buildMessageCard(msg)) ?? []),
                    //       // ...subgroup.messages!.map((msg) => _buildMessageCard(msg)),
                    //     ],
                    //   );
                    // }),
                  ],
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16,
        top: 10,
      ),
      child: Text(
        text,
        style: AppFonts.IbmPlexSans.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildSectionSubHeader(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6), // tiny top gap
      child: Text(
        text,
        style: AppFonts.IbmPlexSans.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.grey,
        ),
      ),
    );
  }

  Widget _buildMessageCard(Messages message) {
    final createdAtDate = DateTime.parse(message.msgMst?.createdAt ?? "");
    final formattedDate = DateFormat('dd-MMM-yy').format(createdAtDate);
    final showUptoDate = DateTime.parse(message.msgMst!.showUpto.toString());
    final formattedDateTime = controller.formatDate(showUptoDate.toString());
    final idColor = Color(
        int.parse(message.student?.color?.replaceFirst('#', '0xff') ?? "0xFFFF49AE"));

    return Obx(() {
      final isSelected = controller.selectedId.value == message.sendedMsgId.toString();
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: GestureDetector(
            onTap: () {
              _navigateToDetailScreen(message, idColor);
              switch (controller.currentFilter.value) {
                case FilterType.inbox:
                  controller.getInboxMsgApi("getInboxMsgDetails/");
                  break;
                case FilterType.lastDay:
                  controller.getInboxMsgApi("getLastdayMsgDetails/");
                  break;
                case FilterType.seen:
                  controller.getInboxMsgApi("getSeenMsgDetails/");
                  break;
                case FilterType.starred:
                  controller.getInboxMsgApi("getStaredMsgDetails/");
                  break;
              }
              // controller.getInboxMsgApi("getInboxMsgDetails/");
            },
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFe9eef9),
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
                  _buildMessageHeader(message, idColor, formattedDate),
                  const SizedBox(height: 8),
                  Text(
                    message.msgMst!.subjectText ?? "",
                    style: AppFonts.IbmPlexSans.copyWith(
                      fontSize: 16,
                      color: AppColors.Blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  _buildMessageFooter(message, formattedDateTime, idColor),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildMessageHeader(Messages message, Color idColor, String date) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: idColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  bottomLeft: Radius.circular(4),
                  bottomRight: Radius.circular(4),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "${message.student?.studentNumber ?? 0}",
                  style: AppFonts.IbmPlexSans.copyWith(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 5),
            Text(
              message.student?.studentName ?? "",
              style: AppFonts.IbmPlexSans.copyWith(
                fontSize: 16,
                color: idColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: AppColors.pink,
              size: 14,
            ),
            const SizedBox(width: 4),
            Text(
              date,
              style: AppFonts.IbmPlexSans.copyWith(
                fontSize: 15,
                color: AppColors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMessageFooter(Messages message, String showUpto, Color idColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Show Upto: $showUpto',
            style: AppFonts.PublicaSans.copyWith(
              fontSize: 13,
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          if (["INDIVIDUALCHAT", "GROUPCHAT"].contains(message.msgMst?.msgChatType))
            GestureDetector(
              onTap: () => _navigateToChatScreen(message, idColor),
              child: Image.asset(
                'assets/images/chat.png',
                height: 26,
                width: 26,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(width: 10),
          _buildStarButton(message),
        ],
      ),
    );
  }

  Widget _buildStarButton(Messages message) {
    final msgPriority = message.msgMst?.msgPriority ?? 0;
    final isStarred = message.isStarred == 1;

    if (msgPriority >= 1 && msgPriority <= 3) return Container();

    return GestureDetector(
      onTap: (msgPriority >= 6 && msgPriority <= 10)
          ? () => controller.updateStarredMsgApi(message.sendedMsgId.toString(), isStarred ? 0 : 1)
          : null,
      child: Image.asset(
        (msgPriority == 4 || msgPriority == 5 || isStarred)
            ? "assets/images/Star_fillled.png"
            : "assets/images/Star.png",
        height: 25,
        width: 25,
        color:
            (msgPriority == 4 || msgPriority == 5 || isStarred) ? AppColors.Yellow : null,
      ),
    );
  }

  void _navigateToDetailScreen(Messages message, Color idColor) {
    controller.selectedId.value = message.sendedMsgId.toString();
    Get.toNamed(
      Routes.detailScreen,
      arguments: {
        'msgId': message.msgId.toString(),
        'sendedMsgId': message.sendedMsgId.toString(),
        'stuName': message.student?.studentName ?? "",
        'studentNumber': message.student?.studentNumber ?? 0,
        'studentMainId': message.student?.studentMainId ?? 0,
        'scholorNo': message.scholarNo ?? "",
      },
    );
  }

  void _navigateToChatScreen(Messages message, Color idColor) {
    final chatType = message.msgMst?.msgChatType;
    final arguments = {
      'msgId': message.msgId.toString(),
      'msgType': chatType,
      'studentMainId': message.student?.studentMainId ?? 0,
      'studentNumber': message.student?.studentNumber ?? 0,
      'studentName': message.student?.studentName ?? "",
      'idColor': idColor,
      'title': message.msgMst!.subjectText ?? "",
    };

    if (chatType == "GROUPCHAT") {
      Get.toNamed(Routes.chatScreen, arguments: arguments);
    } else if (chatType == "INDIVIDUALCHAT") {
      arguments['fiveMember'] = message.msgMst?.fiveMobileNumber ?? [];
      Get.toNamed(Routes.individualChat, arguments: arguments);
    }
  }
}
