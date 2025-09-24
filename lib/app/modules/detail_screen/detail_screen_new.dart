import 'dart:io';

import 'package:e_messenger/app/modules/detail_screen/detail_screen_controller.dart';
import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
import 'package:e_messenger/app/modules/document_preview_screen/document_preview_screen.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../response_model/open_msg_response/open_msg_response.dart';

class DetailScreenNew extends StatelessWidget {
  DetailScreenNew({super.key});

  final DetailScreenController controller = Get.put(DetailScreenController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(new FocusNode());
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: IconButton(
              onPressed: Get.back,
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
              )),
          title: //Text('Details'),
              Text('${controller.scholorNo} - ${controller.studentName}',
                  style: AppFonts.IbmPlexSans.copyWith(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                      color: AppColors.DarkGrey)),
          centerTitle: false,
        ),
        body: Obx(
          () => controller.showLoader.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                        padding:
                            const EdgeInsets.only(left: 18.0, top: 10, right: 18),
                        child: Text(
                          controller.msgItem?.msg_detail?.subject_text ?? "",
                          style: AppFonts.IbmPlexSans.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.Blue,
                          ),
                        )),
                    const SizedBox(height: 5),
                    controller.msgItem == null
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.only(
                                left: 18.0, bottom: 5, right: 18),
                            child: Text(
                              'Show Up to: ${controller.formatDate(controller.msgItem?.msg_detail?.show_upto ?? "")}',
                              //'Show upto',
                              style: AppFonts.PublicaSans.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                                color: AppColors.grey,
                              ),
                            )),
                    ...controller.allWidgetsList.map(
                      (item) {
                        switch (item.msg_type) {
                          case "TEXTAREA-INPUT":
                          case 'TEXTAREA-DISPLAY':
                          case 'TEXTAREA-GROUPCHAT':
                          case 'TEXTAREA-INDIVIDUALCHAT':
                            return buildTextAreaInput(context, item);

                          case "LINK-INPUT":
                          case 'LINK-DISPLAY':
                          case 'LINK-GROUPCHAT':
                          case 'LINK-INDIVIDUALCHAT':
                            return buildLinkItem(context, item);

                          case "OPTION-INPUT":
                          case 'OPTION-DISPLAY':
                          case 'OPTION-GROUPCHAT':
                          case 'OPTION-INDIVIDUALCHAT':
                            return buildOptionInputItem(context, item);

                          case "TEXT-INPUT":
                          case 'TEXT-DISPLAY':
                          case 'TEXT-GROUPCHAT':
                          case 'TEXT-INDIVIDUALCHAT':
                            return buildTextItem(context, item);

                          case "TITLE-INPUT":
                          case 'TITLE-DISPLAY':
                          case 'TITLE-GROUPCHAT':
                          case 'TITLE-INDIVIDUALCHAT':
                            return buildTitleItem(context, item);

                          case "IMAGE-INPUT":
                          case 'IMAGE-DISPLAY':
                          case 'IMAGE-GROUPCHAT':
                          case 'IMAGE-INDIVIDUALCHAT':
                            return buildImageItem(context, item);

                          case "FILE-INPUT":
                          case 'FILE-DISPLAY':
                          case 'FILE-GROUPCHAT':
                          case 'FILE-INDIVIDUALCHAT':
                            return buildFileInput(context, item);

                          case "YOUTUBE-INPUT":
                          case 'YOUTUBE-DISPLAY':
                          case 'YOUTUBE-GROUPCHAT':
                          case 'YOUTUBE-INDIVIDUALCHAT':
                            return buildYoutubeItem(context, item);

                          case "CHECKBOX-INPUT":
                          case 'CHECKBOX-DISPLAY':
                          case 'CHECKBOX-GROUPCHAT':
                          case 'CHECKBOX-INDIVIDUALCHAT':
                            return buildCheckboxItem(context, item);

                          case "CAMERA-INPUT":
                          case 'CAMERA-DISPLAY':
                          case 'CAMERA-GROUPCHAT':
                          case 'CAMERA-INDIVIDUALCHAT':
                            return buildCameraInput(context, item);

                          case "TEXTBOX-INPUT":
                          case 'TEXTBOX-DISPLAY':
                          case 'TEXTBOX-GROUPCHAT':
                          case 'TEXTBOX-INDIVIDUALCHAT':
                            return buildTextbox(context, item);

                          default:
                            return const SizedBox.shrink();
                        }
                      },
                    ),

                    // controller.linkList != null && controller.linkList.isNotEmpty
                    //     ? buildLinkItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.titleList != null && controller.titleList.isNotEmpty
                    //     ? buildTitleItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.textList != null && controller.textList.isNotEmpty
                    //     ? buildTextItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.youtubeList != null && controller.youtubeList.isNotEmpty
                    //     ? buildYoutubeItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.imageList != null && controller.imageList.isNotEmpty
                    //     ? buildImageItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.checkBoxList != null && controller.checkBoxList.isNotEmpty
                    //     ? buildCheckboxItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.optionInputList != null &&
                    //         controller.optionInputList.isNotEmpty
                    //     ? buildOptionInputItem(context)
                    //     : const SizedBox.shrink(),
                    // controller.textBoxList != null && controller.textBoxList.isNotEmpty
                    //     ? buildTextbox(context)
                    //     : const SizedBox.shrink(),
                    // controller.textAreaList != null && controller.textAreaList.isNotEmpty
                    //     ? buildTextAreaInput(context)
                    //     : const SizedBox.shrink(),
                    // controller.cameraInputList != null &&
                    //         controller.cameraInputList.isNotEmpty
                    //     ? buildCameraInput(context)
                    //     : const SizedBox.shrink(),
                    // controller.fileInputList != null && controller.fileInputList.isNotEmpty
                    //     ? buildFileInput(context)
                    //     : const SizedBox.shrink(),

                    /// send button
                    controller.msgItem?.msg_detail?.is_reply_required_any == 1
                        ? Obx(
                            () => controller.showLoader.value
                                ? const Center(child: CircularProgressIndicator())
                                : Container(
                                    child: Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 70.0, left: 20, right: 20),
                                        child: ElevatedButton(
                                          onPressed: controller
                                                  .isFormReadOnly.value
                                              ? null
                                              : () {
                                                  if (controller.isReply == 0) {
                                                    controller.sendReply();
                                                  }
                                                },
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  controller.isFormReadOnly.value
                                                      ? Colors.grey
                                                      : (controller.isReply == 0
                                                          ? AppColors.red
                                                          : Colors.grey)),
                                          child: Text(
                                            controller.isFormReadOnly.value
                                                ? 'Already Submitted'
                                                : 'Send Reply',
                                            style: AppFonts.IbmPlexSans.copyWith(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        )),
                                  ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(height: 1),
                          )
                  ],
                )),
        ),
      ),
    );
  }

// for image
  Widget buildImageItem(BuildContext context, TypeDataList? item) {
    return /*controller.imageList.isNotEmpty
        ? ListView.builder(
            itemCount: controller.imageList.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              print("Image Link: ${controller.imageList[index].data_text?.link}");
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          controller.imageList[index].data_text?.title ?? 'No Title',
                          style: AppFonts.IbmPlexSans.copyWith(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          Get.context!,
                          MaterialPageRoute(
                            builder: (context) => ImagePreviewScreen(
                              imageUrl: controller.imageList[index].data_text?.link ?? "",
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey)),
                        height: 180,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            controller.imageList[index].data_text?.link ?? "",
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          )
        :*/
        item != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          item.data_text?.title ?? 'No Title',
                          style: AppFonts.IbmPlexSans.copyWith(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          Get.context!,
                          MaterialPageRoute(
                            builder: (context) => ImagePreviewScreen(
                              imageUrl: item.data_text?.link ?? "",
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey)),
                        height: 180,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.data_text?.link ?? "",
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink();
  }

  //text type
  Widget buildTextItem(BuildContext context, TypeDataList? item) {
    return /*controller.textList.isNotEmpty
        ? ListView.builder(
            itemCount: controller.textList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                // Make sure to return the Padding widget here
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  // mainAxisSize: MainAxisSize.min,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Html(
                      data: controller.textList[index].data_text?.title ?? '',
                    ),
                    // SizedBox(height: 4),
                    Html(
                      data: controller.textList[index].data_text?.text ?? '',
                      style: {
                        "body": Style(
                          fontSize: FontSize(20),
                          fontWeight: FontWeight.w800,
                          color: Colors.black, // Grey color for the content
                        ),
                      },
                    ),
                  ],
                ),
              );
            },
          )
        :*/
        item != null
            ? Padding(
                // Make sure to return the Padding widget here
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  // mainAxisSize: MainAxisSize.min,
                  // mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Html(
                      data: item.data_text?.title ?? '',
                    ),
                    // SizedBox(height: 4),
                    Html(
                      data: item.data_text?.text ?? '',
                      style: {
                        "body": Style(
                          fontSize: FontSize(20),
                          fontWeight: FontWeight.w800,
                          color: Colors.black, // Grey color for the content
                        ),
                      },
                    ),
                  ],
                ),
              )
            : Container(
                color: Colors.red,
              );
  }

  // for youtube
  Widget buildYoutubeItem(BuildContext context, TypeDataList? item) {
    var videoUrl = item?.data_text?.link;
    print("videourl::: ${videoUrl}");
    return /*controller.youtubeList.isNotEmpty
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: controller.youtubeList.length,
            itemBuilder: (context, index) {
              var videoUrl = controller.youtubeList[index].data_text?.link;
              print("videourl::: ${videoUrl}");

              return Padding(
                // Add the return statement here
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (videoUrl != null && videoUrl.isNotEmpty) {
                            launchURL(videoUrl); // Open YouTube link when tapped
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            child: Image.network(
                              'https://img.youtube.com/vi/${extractVideoId(videoUrl ?? "")}/hqdefault.jpg',
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.black,
                                  child: Center(
                                    child: Image.network(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAUlFOxGAxkxairx9qfOn5FrGdudFXFt8UIw&s",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          controller.youtubeList[index].data_text?.title ??
                              'YouTube Video',
                          style: AppFonts.IbmPlexSans.copyWith(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            if (videoUrl != null && videoUrl.isNotEmpty) {
                              launchURL(videoUrl); // Open YouTube link when tapped
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    "assets/images/youtube.png",
                                    height: 30,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "View YouTube",
                                    style: AppFonts.IbmPlexSans.copyWith(
                                        fontSize: 13, color: AppColors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          )
        :*/
        item != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (videoUrl != null && videoUrl.isNotEmpty) {
                            launchURL(
                                videoUrl); // Open YouTube link when tapped
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            child: Image.network(
                              'https://img.youtube.com/vi/${extractVideoId(videoUrl ?? "")}/hqdefault.jpg',
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.black,
                                  child: Center(
                                    child: Image.network(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAUlFOxGAxkxairx9qfOn5FrGdudFXFt8UIw&s",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          item.data_text?.title ?? 'YouTube Video',
                          style: AppFonts.IbmPlexSans.copyWith(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            if (videoUrl != null && videoUrl.isNotEmpty) {
                              launchURL(
                                  videoUrl); // Open YouTube link when tapped
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    "assets/images/youtube.png",
                                    height: 30,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "View YouTube",
                                    style: AppFonts.IbmPlexSans.copyWith(
                                        fontSize: 13, color: AppColors.grey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink();
  }

  // youtube function to rediret to youtube
  String? extractVideoId(String url) {
    final Uri uri = Uri.parse(url);
    print("uri::${uri}");
    if (uri.host.contains('youtube.com')) {
      return uri.queryParameters['v'] ?? '';
    } else if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.last;
    }
    return '';
  }

  void launchURL(String url) async {
    print("url::${url}");
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // for link
  Widget buildLinkItem(BuildContext context, TypeDataList? item) {
    return /*controller.linkList.isNotEmpty
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: controller.linkList.length,
            itemBuilder: (context, index) {
              var linkUrl = controller.linkList[index].data_text?.link ?? '';
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.linkList[index].data_text?.title ?? 'Link Title',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (linkUrl.isNotEmpty) {
                            launchLinkURL(linkUrl); // Open link when clicked
                          }
                        },
                        child: Text(
                          linkUrl,
                          style: const TextStyle(
                              color: Colors.blue, decoration: TextDecoration.underline),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          )
        : */
        item != null
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.data_text?.title ?? 'Link Title',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (item.data_text?.link?.isNotEmpty ?? false) {
                            launchLinkURL(item.data_text?.link ??
                                ''); // Open link when clicked
                          }
                        },
                        child: Text(
                          item.data_text?.link ?? '',
                          style: const TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink();
  }

  // To open the link in a browser
  void launchLinkURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // for title
  Widget buildTitleItem(BuildContext context, TypeDataList? item) {
    return /*controller.titleList.isNotEmpty
        ? ListView.builder(
            itemCount: controller.titleList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              // if (controller.titleList[index].msg_type != "TITLE-INPUT") {
              //   return SizedBox.shrink();
              // }
              return Padding(
                // Add the return statement here
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                ),
                child: Text(
                  controller.titleList[index].data_text?.title ?? 'Title',
                  style: AppFonts.IbmPlexSans.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          )
        :*/
        item != null
            ? Padding(
                // Add the return statement here
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                ),
                child: Text(
                  item.data_text?.title ?? 'Title',
                  style: AppFonts.IbmPlexSans.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : const SizedBox.shrink();
  }

  //option input
  Widget buildOptionInputItem(BuildContext context, TypeDataList? item) {
    return item != null
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.data_text?.title ?? "",
                      style: AppFonts.IbmPlexSans.copyWith(
                          fontWeight: FontWeight.w600),
                    ),
                    if (item.is_reply_required == 1)
                      Text("*",
                          style: AppFonts.IbmPlexSans.copyWith(
                              color: AppColors.red)),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(() => Column(
                      children: List.generate(
                          item.data_text?.options?.length ?? 0, (i) {
                        final options = item.data_text?.options?[i];

                        return GestureDetector(
                          onTap: controller.isFormReadOnly.value
                              ? null
                              : () {
                                  for (var opt
                                      in item.data_text?.options ?? []) {
                                    opt.isSelect = false; // unselect others
                                  }
                                  options?.isSelect = true; // select current

                                  // Find the index of this item in optionInputList
                                  final optionIndex = controller.optionInputList
                                      .indexWhere((optionItem) =>
                                          optionItem.msg_body_id ==
                                          item.msg_body_id);

                                  if (optionIndex != -1) {
                                    // Update the selectedIndexMap for sendReply method
                                    controller.selectedIndexMap
                                        .putIfAbsent(optionIndex, () => i.obs);
                                    controller.selectedIndexMap[optionIndex]
                                        ?.value = i;
                                    print(
                                        "OPTION-INPUT: Selected option $i for index $optionIndex");
                                  }

                                  controller.optionInputList
                                      .refresh(); // tell GetX to rebuild
                                  controller.allWidgetsList.refresh();
                                },
                          child: Container(
                            color: controller.isFormReadOnly.value
                                ? Colors.grey.shade100
                                : Colors.transparent,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 8.0),
                                    height: 12,
                                    width: 12,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: options?.isSelect == true
                                          ? Colors.green
                                          : Colors.transparent,
                                      border: Border.all(
                                          color: controller.isFormReadOnly.value
                                              ? Colors.grey
                                              : Colors.green),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      options?.option ?? '',
                                      style: AppFonts.PublicaSans.copyWith(
                                        fontSize: 15,
                                        color: options?.isSelect == true
                                            ? AppColors.Blue
                                            : (controller.isFormReadOnly.value
                                                ? Colors.grey
                                                : AppColors.grey),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    )),
              ],
            ),
          )
        : const SizedBox.shrink();
  }

// checkbox input
  Widget buildCheckboxItem(BuildContext context, TypeDataList? item) {
    return /*controller.checkBoxList.isNotEmpty
        ? Obx(
            () => ListView.builder(
              itemCount: controller.checkBoxList.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final checkBoxItem = controller.checkBoxList[index];

                return Container(
                  color: controller.isFormReadOnly.value
                      ? Colors.grey.shade50
                      : Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: controller.isFormReadOnly.value
                              ? null
                              : () {
                                  // Toggle all checkboxes when title is tapped
                                  final allSelected = checkBoxItem.data_text?.options
                                          ?.every((option) => option?.isSelect == true) ??
                                      false;
                                  for (var option
                                      in checkBoxItem.data_text?.options ?? []) {
                                    option?.isSelect = !allSelected;
                                  }
                                  controller.checkBoxList.refresh();
                                },
                          child: Row(
                            children: [
                              Text(
                                checkBoxItem.data_text?.title ?? "",
                                style: AppFonts.IbmPlexSans.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: controller.isFormReadOnly.value
                                      ? Colors.grey
                                      : Colors.black,
                                ),
                              ),
                              if (checkBoxItem.is_reply_required == 1)
                                Text("*",
                                    style: AppFonts.IbmPlexSans.copyWith(
                                        color: AppColors.red)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Column(
                          children: List.generate(
                            checkBoxItem.data_text?.options?.length ?? 0,
                            (i) {
                              final option = checkBoxItem.data_text?.options?[i];

                              return GestureDetector(
                                onTap: controller.isFormReadOnly.value
                                    ? null
                                    : () {
                                        option?.isSelect = !(option?.isSelect ?? false);
                                        controller.checkBoxList.refresh();
                                      },
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: option?.isSelect ?? false,
                                      onChanged: controller.isFormReadOnly.value
                                          ? null
                                          : (value) {
                                              option?.isSelect = value ?? false;
                                              controller.checkBoxList.refresh();
                                            },
                                      activeColor: controller.isFormReadOnly.value
                                          ? Colors.grey
                                          : AppColors.Purple,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        option?.option ?? '',
                                        style: AppFonts.PublicaSans.copyWith(
                                          fontSize: 15,
                                          color: option?.isSelect == true
                                              ? AppColors.Blue
                                              : (controller.isFormReadOnly.value
                                                  ? Colors.grey
                                                  : AppColors.grey),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        :*/
        item != null
            ? Container(
                color: controller.isFormReadOnly.value
                    ? Colors.grey.shade50
                    : Colors.transparent,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: controller.isFormReadOnly.value
                            ? null
                            : () {
                                // Toggle all checkboxes when title is tapped
                                final allSelected = item.data_text?.options
                                        ?.every((option) =>
                                            option.isSelect == true) ??
                                    false;
                                for (var option
                                    in item.data_text?.options ?? []) {
                                  option?.isSelect = !allSelected;
                                }
                                controller.checkBoxList.refresh();
                                controller.allWidgetsList.refresh();
                              },
                        child: Row(
                          children: [
                            Text(
                              item.data_text?.title ?? "",
                              style: AppFonts.IbmPlexSans.copyWith(
                                fontWeight: FontWeight.w600,
                                color: controller.isFormReadOnly.value
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                            if (item.is_reply_required == 1)
                              Text("*",
                                  style: AppFonts.IbmPlexSans.copyWith(
                                      color: AppColors.red)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        children: List.generate(
                          item.data_text?.options?.length ?? 0,
                          (i) {
                            final option = item.data_text?.options?[i];

                            return GestureDetector(
                              onTap: controller.isFormReadOnly.value
                                  ? null
                                  : () {
                                      option?.isSelect =
                                          !(option.isSelect ?? false);
                                      controller.checkBoxList.refresh();
                                      controller.allWidgetsList.refresh();
                                    },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: option?.isSelect ?? false,
                                    onChanged: controller.isFormReadOnly.value
                                        ? null
                                        : (value) {
                                            option?.isSelect = value ?? false;
                                            controller.checkBoxList.refresh();
                                            controller.allWidgetsList.refresh();
                                          },
                                    activeColor: controller.isFormReadOnly.value
                                        ? Colors.grey
                                        : AppColors.Purple,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      option?.option ?? '',
                                      style: AppFonts.PublicaSans.copyWith(
                                        fontSize: 15,
                                        color: option?.isSelect == true
                                            ? AppColors.Blue
                                            : (controller.isFormReadOnly.value
                                                ? Colors.grey
                                                : AppColors.grey),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : const SizedBox.shrink();
  }
// camera input
/*  Widget buildCameraInput(BuildContext context, TypeDataList item) {
    return GetBuilder<DetailScreenController>(
      init: DetailScreenController(),
      // Initialize the controller (or use Get.find if it's already put)
      builder: (controller) {
        return controller.cameraInputList.isNotEmpty
            ? ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.cameraInputList.length,
                itemBuilder: (context, j) {
                  if (controller.images.length <= j) {
                    controller.images
                        .add([]); // Ensure the list is long enough for the current index
                  }
                  if (controller.imageUrls.length <= j) {
                    controller.imageUrls.add([]);
                  }

                  final hasUploadedImages = controller.imageUrls[j].isNotEmpty;
                  final hasLocalImages = controller.images[j].isNotEmpty;
                  final isReadOnly = controller.isFormReadOnly.value;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end, // Align the entire column to the end
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                      MainAxisAlignment.end, // Align text to the end
                                  children: [
                                    const Text(
                                      "Camera Input",
                                      style: TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                    if (controller.cameraInputList[j].is_reply_required ==
                                        1)
                                      // if (controller
                                      //         .msgBodyList[j].data?[0].is_reply_required ==
                                      //     1)
                                      Text(
                                        "*",
                                        style: AppFonts.IbmPlexSans.copyWith(
                                            color: AppColors.red),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Adjust image display to be aligned from start (left)
                                // controller.images[j].isNotEmpty
                                //     ? Column(
                                //         crossAxisAlignment: CrossAxisAlignment
                                //             .start, // Align images to the left
                                //         children: controller.images[j].map((imagePath) {
                                //           return Padding(
                                //             padding: const EdgeInsets.all(8.0),
                                //             child: Image.file(
                                //               File(imagePath),
                                //               width: 130,
                                //               height: 130,
                                //               fit: BoxFit.cover,
                                //             ),
                                //           );
                                //         }).toList(),
                                //       )
                                //     : SizedBox.shrink(),

                                if (isReadOnly && hasUploadedImages)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: controller.imageUrls[j].map((imageUrl) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.network(
                                          imageUrl,
                                          width: 130,
                                          height: 130,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Container(
                                              width: 130,
                                              height: 130,
                                              color: Colors.grey,
                                              child: const Center(
                                                child: Icon(Icons.error),
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }).toList(),
                                  ),

                                // Show local images (editing mode)
                                if (!isReadOnly && hasLocalImages)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: controller.images[j].map((imagePath) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Image.file(
                                          File(imagePath),
                                          width: 130,
                                          height: 130,
                                          fit: BoxFit.cover,
                                        ),
                                      );
                                    }).toList(),
                                  ),

                                // Visibility(
                                //   visible: controller.images[j]
                                //       .isEmpty, // Show only when no image is picked
                                //   child: GestureDetector(
                                //     onTap: () async {
                                //       await controller.pickImage(context,
                                //           j); // Call the pickImage method to open the option sheet
                                //     },
                                //     child: Container(
                                //       decoration: BoxDecoration(
                                //         border: Border.all(color: Colors.grey),
                                //         color: AppColors.red,
                                //         borderRadius: BorderRadius.circular(10),
                                //       ),
                                //       child: Padding(
                                //         padding: const EdgeInsets.symmetric(
                                //             horizontal: 8.0, vertical: 4.0),
                                //         child: Row(
                                //           mainAxisSize:
                                //               MainAxisSize.min, // Minimize space usage
                                //           mainAxisAlignment: MainAxisAlignment
                                //               .center, // Center the content horizontally
                                //           children: [
                                //             Icon(
                                //               Icons.camera_alt_outlined,
                                //               color: Colors.white,
                                //             ),
                                //             const SizedBox(width: 4),
                                //             Text(
                                //               'Add Image',
                                //               style: TextStyle(
                                //                   color: Colors.white, fontSize: 14),
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),

                                Visibility(
                                  visible: !isReadOnly && !hasUploadedImages,
                                  child: GestureDetector(
                                    onTap: () async {
                                      await controller.pickImage(context, j);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        color: AppColors.red,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 4.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.camera_alt_outlined,
                                              color: Colors.white,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              'Add Image',
                                              style: TextStyle(
                                                  color: Colors.white, fontSize: 14),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),
                                // Visibility(
                                //   visible: controller.images[j].isNotEmpty,
                                //   child: GestureDetector(
                                //     onTap: controller.images[j].isNotEmpty
                                //         ? () {
                                //             controller.removeImage(
                                //                 j); // Remove the selected image
                                //           }
                                //         : null,
                                //     child: Container(
                                //       decoration: BoxDecoration(
                                //         border: Border.all(color: Colors.grey),
                                //         color: AppColors.red,
                                //         borderRadius: BorderRadius.circular(10),
                                //       ),
                                //       child: Padding(
                                //         padding: const EdgeInsets.symmetric(
                                //             horizontal: 8.0, vertical: 4.0),
                                //         child: Row(
                                //           mainAxisSize:
                                //               MainAxisSize.min, // Minimize space usage
                                //           mainAxisAlignment: MainAxisAlignment
                                //               .center, // Center the content horizontally
                                //           children: [
                                //             Icon(
                                //               Icons.camera_enhance,
                                //               color: Colors.white,
                                //             ),
                                //             const SizedBox(width: 4),
                                //             Text(
                                //               'Remove Image',
                                //               style: TextStyle(
                                //                   color: Colors.white, fontSize: 14),
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                // ),

                                Visibility(
                                    visible: !isReadOnly && hasLocalImages,
                                    child: GestureDetector(
                                      onTap: () {
                                        controller.removeImage(j);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey),
                                          color: AppColors.red,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.0, vertical: 4.0),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.camera_enhance,
                                                color: Colors.white,
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Text(
                                                'Remove Image',
                                                style: TextStyle(
                                                    color: Colors.white, fontSize: 14),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ))
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            : const SizedBox.shrink();
      },
    );
  }*/

  // camera input
  Widget buildCameraInput(BuildContext context, TypeDataList item) {
    return GetBuilder<DetailScreenController>(
      builder: (controller) {
        // Find the index of this item in the cameraInputList
        int index = controller.cameraInputList.indexWhere(
            (cameraItem) => cameraItem.msg_body_id == item.msg_body_id);

        if (index == -1) {
          // If not found in cameraInputList, add it and get the new index
          controller.cameraInputList.add(item);
          index = controller.cameraInputList.length - 1;
        }

        // Ensure lists are long enough
        if (controller.images.length <= index) {
          controller.images.add([]);
        }
        if (controller.imageUrls.length <= index) {
          controller.imageUrls.add([]);
        }

        final hasUploadedImages = controller.imageUrls[index].isNotEmpty;
        final hasLocalImages = controller.images[index].isNotEmpty;
        final isReadOnly = controller.isFormReadOnly.value;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            "Camera Input",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          if (item.is_reply_required == 1)
                            Text(
                              "*",
                              style: AppFonts.IbmPlexSans.copyWith(
                                  color: AppColors.red),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Show uploaded images in read-only mode
                      if (isReadOnly && hasUploadedImages)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: controller.imageUrls[index].map((imageUrl) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                imageUrl,
                                width: 130,
                                height: 130,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 130,
                                    height: 130,
                                    color: Colors.grey,
                                    child: const Center(
                                      child: Icon(Icons.error),
                                    ),
                                  );
                                },
                              ),
                            );
                          }).toList(),
                        ),

                      // Show local images (editing mode)

                      if (!isReadOnly && hasLocalImages)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: controller.images[index].map((imagePath) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.file(
                                File(imagePath),
                                width: 130,
                                height: 130,
                                fit: BoxFit.cover,
                              ),
                            );
                          }).toList(),
                        ),

                      // Add image button - Show when not read-only and no uploaded images
                      Visibility(
                        visible: !isReadOnly && !hasUploadedImages,
                        child: GestureDetector(
                          onTap: () async {
                            await controller.pickImage(context, index);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              color: AppColors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 4.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.camera_alt_outlined,
                                    color: Colors.white,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Add Image',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Remove image button
                      Visibility(
                          visible: !isReadOnly && hasLocalImages,
                          child: GestureDetector(
                            onTap: () {
                              controller.removeImage(index);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                color: AppColors.red,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 4.0),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.camera_enhance,
                                      color: Colors.white,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Text(
                                      'Remove Image',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 14),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ))
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

//file input
//   Widget buildFileInput(BuildContext context) {
//     return GetBuilder<DetailScreenController>(
//       init: DetailScreenController(), // Make sure to initialize the controller
//       builder: (controller) {
//         return controller.fileInputList.isNotEmpty
//             ? ListView.builder(
//                 itemCount: controller.fileInputList.length,
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemBuilder: (context, index) {
//                   var fileItem = controller.fileInputList[index];
//                   var selectedFilePath = controller.selectedFilePaths.length > index
//                       ? controller.selectedFilePaths[index]
//                       : ''; // Safely get the selected file path
//
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 18),
//                     child: Container(
//                       padding: const EdgeInsets.all(8.0),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Text(
//                                 "File-Input",
//                                 style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(right: 18.0),
//                                 child: fileItem.is_reply_required == 1
//                                     ? Text(
//                                         "*",
//                                         style: AppFonts.IbmPlexSans.copyWith(
//                                             color: AppColors.red),
//                                       )
//                                     : Container(),
//                               ),
//                             ],
//                           ),
//                           Visibility(
//                             visible: !controller.isFormReadOnly.value,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.end,
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         border: Border.all(color: Colors.grey.shade200),
//                                         color: AppColors.red,
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                       child: GestureDetector(
//                                         onTap: () async {
//                                           await controller
//                                               .pickFile(index); // Trigger file pick
//                                         },
//                                         child: Padding(
//                                           padding: const EdgeInsets.all(8.0),
//                                           child: Row(
//                                             children: [
//                                               Padding(
//                                                 padding: const EdgeInsets.symmetric(
//                                                     horizontal: 8.0),
//                                                 child: Icon(
//                                                   Icons.attach_file,
//                                                   color: Colors.white,
//                                                 ),
//                                               ),
//                                               Text(
//                                                 'Add File',
//                                                 style: AppFonts.PublicaSans.copyWith(
//                                                     color: Colors.white, fontSize: 14),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           if (selectedFilePath.isNotEmpty)
//                             Padding(
//                               padding: const EdgeInsets.only(top: 8.0, left: 8.0),
//                               child: Column(
//                                 children: [
//                                   Text(
//                                     selectedFilePath.split('/').last,
//                                     style: AppFonts.PublicaSans.copyWith(
//                                       fontSize: 14,
//                                       color: Colors.black,
//                                     ),
//                                   ),
//                                   Container(
//                                     height: 1,
//                                     color: Colors.grey.shade200,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           Visibility(
//                             visible: !controller.isFormReadOnly.value,
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   Container(
//                                     width: 130,
//                                     decoration: BoxDecoration(
//                                       border: Border.all(color: Colors.grey.shade200),
//                                       color: AppColors.red,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: GestureDetector(
//                                       onTap: selectedFilePath.isNotEmpty
//                                           ? () {
//                                               controller
//                                                   .removeDocument(index); // Remove file
//                                             }
//                                           : null,
//                                       child: Padding(
//                                         padding: const EdgeInsets.all(8.0),
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Icon(
//                                               Icons.delete,
//                                               color: Colors.white,
//                                             ),
//                                             const SizedBox(width: 4),
//                                             Text(
//                                               'Remove file',
//                                               style: AppFonts.PublicaSans.copyWith(
//                                                   color: Colors.white, fontSize: 14),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               )
//             : SizedBox.shrink();
//       },
//     );
//   }

  Widget buildFileInput(BuildContext context, TypeDataList item) {
    return GetBuilder<DetailScreenController>(
      builder: (controller) {
        // Find the index of this item in the fileInputList
        int index = controller.fileInputList
            .indexWhere((fileItem) => fileItem.msg_body_id == item.msg_body_id);

        if (index == -1) {
          // If not found in fileInputList, add it and get the new index
          controller.fileInputList.add(item);
          index = controller.fileInputList.length - 1;
        }

        // Ensure we have enough elements
        while (controller.selectedFilePaths.length <= index) {
          controller.selectedFilePaths.add('');
        }
        while (controller.fileUrls.length <= index) {
          controller.fileUrls.add('');
        }

        final selectedFilePath = controller.selectedFilePaths[index];
        final uploadedFileUrl = controller.fileUrls[index];
        final isReadOnly = controller.isFormReadOnly.value;
        bool hasUploadedFile = uploadedFileUrl.isNotEmpty;
        final hasLocalFile = selectedFilePath.isNotEmpty;

        // For read-only mode, check if we have reply data with file URL
        if (isReadOnly && !hasUploadedFile) {
          final msgBodyId = item.msg_body_id?.toString();
          if (msgBodyId != null &&
              controller.replyData.containsKey(msgBodyId)) {
            final reply = controller.replyData[msgBodyId];
            if (reply['type'] == 'FILE-INPUT') {
              final fileUrl = reply['data']['imageURIsave'] ?? '';
              if (fileUrl.isNotEmpty && controller.fileUrls.length > index) {
                controller.fileUrls[index] = fileUrl;
                hasUploadedFile = true;
              }
            }
          }
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 18),
          child: Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "File-Input",
                      style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 18.0),
                      child: item.is_reply_required == 1
                          ? Text(
                              "*",
                              style: AppFonts.IbmPlexSans.copyWith(
                                  color: AppColors.red),
                            )
                          : Container(),
                    ),
                  ],
                ),

                // Show uploaded file in read-only mode (with preview, no remove)
                if (isReadOnly && hasUploadedFile)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey),
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.description,
                            size: 40,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  uploadedFileUrl.split('/').last,
                                  style: AppFonts.PublicaSans.copyWith(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DocumentPreviewScreen(
                                          documentUrl: uploadedFileUrl,
                                          fileName: uploadedFileUrl.split('/').last,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "View Document",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Show uploaded file in edit mode (with preview and remove)
                if (!isReadOnly && hasUploadedFile)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey),
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.description,
                            size: 40,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  uploadedFileUrl.split('/').last,
                                  style: AppFonts.PublicaSans.copyWith(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DocumentPreviewScreen(
                                          documentUrl: uploadedFileUrl,
                                          fileName: uploadedFileUrl.split('/').last,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "View Document",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Remove uploaded file button (edit mode)
                Visibility(
                  visible: !isReadOnly && hasUploadedFile,
                  child: GestureDetector(
                    onTap: () {
                      controller.removeDocument(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.attach_file,
                              color: Colors.white,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Remove Uploaded Document',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Add file button - Show when not read-only and no uploaded file (like images)
                Visibility(
                  visible: !isReadOnly && !hasUploadedFile,
                  child: GestureDetector(
                    onTap: () async {
                      await controller.pickFile(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.attach_file,
                              color: Colors.white,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Add File',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Show local file (editing mode) - with preview and remove
                if (!isReadOnly && hasLocalFile && !hasUploadedFile)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey),
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.description,
                            size: 40,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedFilePath.split('/').last,
                                  style: AppFonts.PublicaSans.copyWith(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DocumentPreviewScreen(
                                          documentUrl: selectedFilePath,
                                          fileName: selectedFilePath.split('/').last,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "View Document",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 8),

                // Remove document button (editing mode) - like images
                Visibility(
                  visible: !isReadOnly && hasLocalFile && !hasUploadedFile,
                  child: GestureDetector(
                    onTap: () {
                      controller.removeDocument(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.attach_file,
                              color: Colors.white,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Remove Document',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget buildFileInput(BuildContext context, TypeDataList item) {
  //   return GetBuilder<DetailScreenController>(
  //     builder: (controller) {
  //       return controller.fileInputList.isNotEmpty
  //           ? ListView.builder(
  //               itemCount: controller.fileInputList.length,
  //               shrinkWrap: true,
  //               physics: const NeverScrollableScrollPhysics(),
  //               itemBuilder: (context, index) {
  //                 // Ensure we have enough elements
  //                 while (controller.selectedFilePaths.length <= index) {
  //                   controller.selectedFilePaths.add('');
  //                 }
  //                 while (controller.fileUrls.length <= index) {
  //                   controller.fileUrls.add('');
  //                 }
  //
  //                 final fileItem = controller.fileInputList[index];
  //                 final selectedFilePath = controller.selectedFilePaths[index];
  //                 final uploadedFileUrl = controller.fileUrls[index];
  //                 final isReadOnly = controller.isFormReadOnly.value;
  //                 bool hasUploadedFile = uploadedFileUrl.isNotEmpty;
  //                 final hasLocalFile = selectedFilePath.isNotEmpty;
  //
  //                 // For read-only mode, check if we have reply data with file URL
  //                 if (isReadOnly && !hasUploadedFile) {
  //                   final msgBodyId = fileItem.msg_body_id?.toString();
  //                   if (msgBodyId != null &&
  //                       controller.replyData.containsKey(msgBodyId)) {
  //                     final reply = controller.replyData[msgBodyId];
  //                     if (reply['type'] == 'FILE-INPUT') {
  //                       final fileUrl = reply['data']['imageURIsave'] ?? '';
  //                       if (fileUrl.isNotEmpty && controller.fileUrls.length > index) {
  //                         controller.fileUrls[index] = fileUrl;
  //                         hasUploadedFile = true;
  //                       }
  //                     }
  //                   }
  //                 }
  //
  //                 return Padding(
  //                   padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 18),
  //                   child: Container(
  //                     padding: const EdgeInsets.all(8.0),
  //                     decoration: BoxDecoration(
  //                       borderRadius: BorderRadius.circular(10),
  //                       border: Border.all(color: Colors.grey),
  //                     ),
  //                     child: Column(
  //                       children: [
  //                         Row(
  //                           mainAxisAlignment: MainAxisAlignment.end,
  //                           children: [
  //                             Text(
  //                               "File-Input",
  //                               style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
  //                             ),
  //                             Padding(
  //                               padding: const EdgeInsets.only(right: 18.0),
  //                               child: fileItem.is_reply_required == 1
  //                                   ? Text(
  //                                       "*",
  //                                       style: AppFonts.IbmPlexSans.copyWith(
  //                                           color: AppColors.red),
  //                                     )
  //                                   : Container(),
  //                             ),
  //                           ],
  //                         ),
  //
  //                         // Show uploaded file name in read-only mode
  //                         if (isReadOnly && hasUploadedFile)
  //                           Padding(
  //                             padding: const EdgeInsets.all(8.0),
  //                             child: Column(
  //                               children: [
  //                                 Text(
  //                                   uploadedFileUrl.split('/').last,
  //                                   style: AppFonts.PublicaSans.copyWith(
  //                                     fontSize: 14,
  //                                     color: Colors.black,
  //                                   ),
  //                                 ),
  //                                 const SizedBox(height: 8),
  //                                 GestureDetector(
  //                                   onTap: () {
  //                                     controller.launchLinkURL(uploadedFileUrl);
  //                                   },
  //                                   child: const Text(
  //                                     "View File",
  //                                     style: TextStyle(
  //                                       color: Colors.blue,
  //                                       decoration: TextDecoration.underline,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //
  //                         // Show add file button only if not read-only and no uploaded file
  //                         if (!isReadOnly && !hasUploadedFile)
  //                           Row(
  //                             mainAxisAlignment: MainAxisAlignment.end,
  //                             children: [
  //                               Padding(
  //                                 padding: const EdgeInsets.all(8.0),
  //                                 child: Visibility(
  //                                   visible: selectedFilePath.isEmpty,
  //                                   child: Container(
  //                                     decoration: BoxDecoration(
  //                                       border: Border.all(color: Colors.grey.shade200),
  //                                       color: AppColors.red,
  //                                       borderRadius: BorderRadius.circular(10),
  //                                     ),
  //                                     child: GestureDetector(
  //                                       onTap: () async {
  //                                         await controller.pickFile(index);
  //                                       },
  //                                       child: Padding(
  //                                         padding: const EdgeInsets.all(8.0),
  //                                         child: Row(
  //                                           children: [
  //                                             const Padding(
  //                                               padding:
  //                                                   EdgeInsets.symmetric(horizontal: 8.0),
  //                                               child: Icon(
  //                                                 Icons.attach_file,
  //                                                 color: Colors.white,
  //                                               ),
  //                                             ),
  //                                             Text(
  //                                               'Add File',
  //                                               style: AppFonts.PublicaSans.copyWith(
  //                                                   color: Colors.white, fontSize: 14),
  //                                             ),
  //                                           ],
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ],
  //                           ),
  //
  //                         // Show local file name when selected
  //                         if (!isReadOnly && hasLocalFile && !hasUploadedFile)
  //                           Padding(
  //                             padding: const EdgeInsets.only(top: 8.0, left: 8.0),
  //                             child: Column(
  //                               children: [
  //                                 Text(
  //                                   selectedFilePath.split('/').last,
  //                                   style: AppFonts.PublicaSans.copyWith(
  //                                     fontSize: 14,
  //                                     color: Colors.black,
  //                                   ),
  //                                 ),
  //                                 Container(
  //                                   height: 1,
  //                                   color: Colors.grey.shade200,
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //
  //                         // Show remove button only if not read-only and has local file
  //                         if (!isReadOnly && hasLocalFile && !hasUploadedFile)
  //                           Padding(
  //                             padding: const EdgeInsets.all(8.0),
  //                             child: Row(
  //                               mainAxisAlignment: MainAxisAlignment.end,
  //                               children: [
  //                                 Container(
  //                                   width: 130,
  //                                   decoration: BoxDecoration(
  //                                     border: Border.all(color: Colors.grey.shade200),
  //                                     color: AppColors.red,
  //                                     borderRadius: BorderRadius.circular(10),
  //                                   ),
  //                                   child: GestureDetector(
  //                                     onTap: () {
  //                                       controller.removeDocument(index);
  //                                     },
  //                                     child: Padding(
  //                                       padding: const EdgeInsets.all(8.0),
  //                                       child: Row(
  //                                         mainAxisSize: MainAxisSize.min,
  //                                         mainAxisAlignment: MainAxisAlignment.center,
  //                                         children: [
  //                                           const Icon(
  //                                             Icons.delete,
  //                                             color: Colors.white,
  //                                           ),
  //                                           const SizedBox(width: 4),
  //                                           Text(
  //                                             'Remove file',
  //                                             style: AppFonts.PublicaSans.copyWith(
  //                                                 color: Colors.white, fontSize: 14),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                       ],
  //                     ),
  //                   ),
  //                 );
  //               },
  //             )
  //           : const SizedBox.shrink();
  //     },
  //   );
  // }

// textbox input

  // textbox input
  Widget buildTextbox(BuildContext context, TypeDataList item) {
    return GetBuilder<DetailScreenController>(
      builder: (controller) {
        // Find the index of this item in the textBoxList
        int index = controller.textBoxList.indexWhere(
            (textBoxItem) => textBoxItem.msg_body_id == item.msg_body_id);

        if (index == -1) {
          // If not found in textBoxList, add it and get the new index
          controller.textBoxList.add(item);
          index = controller.textBoxList.length - 1;

          // Ensure we have enough controllers
          while (controller.inputControllers.length <= index) {
            controller.inputControllers.add(TextEditingController());
          }
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    item.data_text?.title ?? "No Title",
                    style: AppFonts.IbmPlexSans.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: controller.isFormReadOnly.value
                          ? Colors.grey
                          : Colors.black,
                    ),
                  ),
                  if (item.is_reply_required == 1)
                    Text("*",
                        style: AppFonts.IbmPlexSans.copyWith(
                            color: AppColors.red)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextField(
                  controller: controller.inputControllers[index],
                  enabled: !controller.isFormReadOnly.value,
                  style: TextStyle(
                    color: controller.isFormReadOnly.value
                        ? Colors.grey.shade600
                        : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: item.data_text?.placeholder,
                    filled: true,
                    fillColor: controller.isFormReadOnly.value
                        ? Colors.grey.shade100
                        : Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 16.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: controller.isFormReadOnly.value
                                ? Colors.grey.shade300
                                : Colors.grey.shade300)),
                    disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade300)),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  // Widget buildTextbox(BuildContext context, TypeDataList? item) {
  //   return controller.textBoxList.isNotEmpty
  //       ? Obx(
  //           () => ListView.builder(
  //             itemCount: controller.textBoxList.length,
  //             shrinkWrap: true,
  //             physics: const NeverScrollableScrollPhysics(),
  //             itemBuilder: (context, index) {
  //               return Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
  //                 child: Column(
  //                   children: [
  //                     Row(
  //                       mainAxisAlignment: MainAxisAlignment.start,
  //                       children: [
  //                         Text(
  //                           controller.textBoxList[index].data_text?.title ?? "No Title",
  //                           style: AppFonts.IbmPlexSans.copyWith(
  //                             fontSize: 17,
  //                             fontWeight: FontWeight.w600,
  //                             color: controller.isFormReadOnly.value
  //                                 ? Colors.grey
  //                                 : Colors.black,
  //                           ),
  //                         ),
  //                         if (controller.textBoxList[index].is_reply_required == 1)
  //                           Text("*",
  //                               style:
  //                                   AppFonts.IbmPlexSans.copyWith(color: AppColors.red)),
  //                       ],
  //                     ),
  //                     Padding(
  //                       padding: const EdgeInsets.symmetric(vertical: 8.0),
  //                       child: TextField(
  //                         controller: controller.inputControllers[index],
  //                         enabled: !controller.isFormReadOnly.value,
  //                         style: TextStyle(
  //                           color: controller.isFormReadOnly.value
  //                               ? Colors.grey.shade600
  //                               : Colors.black,
  //                         ),
  //                         decoration: InputDecoration(
  //                           hintText:
  //                               controller.textBoxList[index].data_text?.placeholder,
  //                           filled: true,
  //                           fillColor: controller.isFormReadOnly.value
  //                               ? Colors.grey.shade100
  //                               : Colors.white,
  //                           contentPadding: const EdgeInsets.symmetric(
  //                               vertical: 16.0, horizontal: 16.0),
  //                           border: OutlineInputBorder(
  //                             borderRadius: BorderRadius.circular(12),
  //                             borderSide: BorderSide.none,
  //                           ),
  //                           enabledBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(
  //                                   color: controller.isFormReadOnly.value
  //                                       ? Colors.grey.shade300
  //                                       : Colors.grey.shade300)),
  //                           disabledBorder: OutlineInputBorder(
  //                               borderSide: BorderSide(color: Colors.grey.shade300)),
  //                         ),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               );
  //             },
  //           ),
  //         )
  //       : item != null
  //           ? Padding(
  //               padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
  //               child: Column(
  //                 children: [
  //                   Row(
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Text(
  //                         item.data_text?.title ?? "No Title",
  //                         style: AppFonts.IbmPlexSans.copyWith(
  //                           fontSize: 17,
  //                           fontWeight: FontWeight.w600,
  //                           color: controller.isFormReadOnly.value
  //                               ? Colors.grey
  //                               : Colors.black,
  //                         ),
  //                       ),
  //                       if (item.is_reply_required == 1)
  //                         Text("*",
  //                             style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red)),
  //                     ],
  //                   ),
  //                   Padding(
  //                     padding: const EdgeInsets.symmetric(vertical: 8.0),
  //                     child: TextField(
  //                       controller: controller.inputControllers[0],
  //                       enabled: !controller.isFormReadOnly.value,
  //                       style: TextStyle(
  //                         color: controller.isFormReadOnly.value
  //                             ? Colors.grey.shade600
  //                             : Colors.black,
  //                       ),
  //                       decoration: InputDecoration(
  //                         hintText: item.data_text?.placeholder,
  //                         filled: true,
  //                         fillColor: controller.isFormReadOnly.value
  //                             ? Colors.grey.shade100
  //                             : Colors.white,
  //                         contentPadding: const EdgeInsets.symmetric(
  //                             vertical: 16.0, horizontal: 16.0),
  //                         border: OutlineInputBorder(
  //                           borderRadius: BorderRadius.circular(12),
  //                           borderSide: BorderSide.none,
  //                         ),
  //                         enabledBorder: OutlineInputBorder(
  //                             borderSide: BorderSide(
  //                                 color: controller.isFormReadOnly.value
  //                                     ? Colors.grey.shade300
  //                                     : Colors.grey.shade300)),
  //                         disabledBorder: OutlineInputBorder(
  //                             borderSide: BorderSide(color: Colors.grey.shade300)),
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             )
  //           : const SizedBox.shrink();
  // }

  //textarea input
  Widget buildTextAreaInput(BuildContext context, TypeDataList item) {
    return GetBuilder<DetailScreenController>(
      builder: (controller) {
        // Find the index of this item in the textAreaList
        int index = controller.textAreaList.indexWhere(
            (textAreaItem) => textAreaItem.msg_body_id == item.msg_body_id);

        if (index == -1) {
          // If not found in textAreaList, add it and get the new index
          controller.textAreaList.add(item);
          index = controller.textAreaList.length - 1;
        }

        return Container(
          color: controller.isFormReadOnly.value
              ? Colors.grey.shade50
              : Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item.data_text?.title ?? 'Title',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: controller.isFormReadOnly.value
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                    if (item.is_reply_required == 1)
                      Text("*",
                          style: AppFonts.IbmPlexSans.copyWith(
                              color: AppColors.red)),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: controller.isFormReadOnly.value
                            ? Colors.grey.shade300
                            : Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                    color: controller.isFormReadOnly.value
                        ? Colors.grey.shade100
                        : Colors.white,
                  ),
                  child: TextField(
                    controller:
                        TextEditingController(text: item.data_text?.text ?? ""),
                    enabled: !controller.isFormReadOnly.value,
                    maxLines: 5,
                    style: TextStyle(
                      color: controller.isFormReadOnly.value
                          ? Colors.grey.shade600
                          : Colors.black,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(8),
                      hintText: item.data_text?.placeholder,
                    ),
                    onChanged: controller.isFormReadOnly.value
                        ? null
                        : (value) {
                            item.data_text?.text = value;
                          },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //textarea input
  // Widget buildTextAreaInput(BuildContext context, TypeDataList? item) {
  //   return controller.textAreaList.isNotEmpty
  //       ? Obx(
  //           () => ListView.builder(
  //             itemCount: controller.textAreaList.length,
  //             physics: const NeverScrollableScrollPhysics(),
  //             shrinkWrap: true,
  //             itemBuilder: (context, index) {
  //               var textArea = controller.textAreaList[index];
  //
  //               return Container(
  //                 color: controller.isFormReadOnly.value
  //                     ? Colors.grey.shade50
  //                     : Colors.transparent,
  //                 child: Padding(
  //                   padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Row(
  //                         children: [
  //                           Text(
  //                             textArea.data_text?.title ?? 'Title',
  //                             style: TextStyle(
  //                               fontSize: 16,
  //                               fontWeight: FontWeight.bold,
  //                               color: controller.isFormReadOnly.value
  //                                   ? Colors.grey
  //                                   : Colors.black,
  //                             ),
  //                           ),
  //                           if (textArea.is_reply_required == 1)
  //                             Text("*",
  //                                 style: AppFonts.IbmPlexSans.copyWith(
  //                                     color: AppColors.red)),
  //                         ],
  //                       ),
  //                       const SizedBox(height: 8),
  //                       Container(
  //                         decoration: BoxDecoration(
  //                           border: Border.all(
  //                               color: controller.isFormReadOnly.value
  //                                   ? Colors.grey.shade300
  //                                   : Colors.grey),
  //                           borderRadius: BorderRadius.circular(8),
  //                           color: controller.isFormReadOnly.value
  //                               ? Colors.grey.shade100
  //                               : Colors.white,
  //                         ),
  //                         child: TextField(
  //                           controller: TextEditingController(
  //                               text: textArea.data_text?.text ?? ""),
  //                           enabled: !controller.isFormReadOnly.value,
  //                           maxLines: 5,
  //                           style: TextStyle(
  //                             color: controller.isFormReadOnly.value
  //                                 ? Colors.grey.shade600
  //                                 : Colors.black,
  //                           ),
  //                           decoration: InputDecoration(
  //                             border: InputBorder.none,
  //                             contentPadding: const EdgeInsets.all(8),
  //                             hintText: controller.isFormReadOnly.value
  //                                 ? ''
  //                                 : 'Type your details here...',
  //                           ),
  //                           onChanged: controller.isFormReadOnly.value
  //                               ? null
  //                               : (value) {
  //                                   textArea.data_text?.text = value;
  //                                 },
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               );
  //             },
  //           ),
  //         )
  //       : item != null
  //           ? Container(
  //               color: controller.isFormReadOnly.value
  //                   ? Colors.grey.shade50
  //                   : Colors.transparent,
  //               child: Padding(
  //                 padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.start,
  //                   children: [
  //                     Row(
  //                       children: [
  //                         Text(
  //                           item.data_text?.title ?? 'Title',
  //                           style: TextStyle(
  //                             fontSize: 16,
  //                             fontWeight: FontWeight.bold,
  //                             color: controller.isFormReadOnly.value
  //                                 ? Colors.grey
  //                                 : Colors.black,
  //                           ),
  //                         ),
  //                         if (item.is_reply_required == 1)
  //                           Text("*",
  //                               style:
  //                                   AppFonts.IbmPlexSans.copyWith(color: AppColors.red)),
  //                       ],
  //                     ),
  //                     const SizedBox(height: 8),
  //                     Container(
  //                       decoration: BoxDecoration(
  //                         border: Border.all(
  //                             color: controller.isFormReadOnly.value
  //                                 ? Colors.grey.shade300
  //                                 : Colors.grey),
  //                         borderRadius: BorderRadius.circular(8),
  //                         color: controller.isFormReadOnly.value
  //                             ? Colors.grey.shade100
  //                             : Colors.white,
  //                       ),
  //                       child: TextField(
  //                         controller:
  //                             TextEditingController(text: item.data_text?.text ?? ""),
  //                         enabled: !controller.isFormReadOnly.value,
  //                         maxLines: 5,
  //                         style: TextStyle(
  //                           color: controller.isFormReadOnly.value
  //                               ? Colors.grey.shade600
  //                               : Colors.black,
  //                         ),
  //                         decoration: InputDecoration(
  //                           border: InputBorder.none,
  //                           contentPadding: const EdgeInsets.all(8),
  //                           hintText: controller.isFormReadOnly.value
  //                               ? ''
  //                               : 'Type your details here...',
  //                         ),
  //                         onChanged: controller.isFormReadOnly.value
  //                             ? null
  //                             : (value) {
  //                                 item.data_text?.text = value;
  //                               },
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //             )
  //           : const SizedBox.shrink();
  // }
}
