import 'dart:io';

import 'package:e_messenger/app/modules/chat_screen/chat_controller.dart';
import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../routes/app_pages.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});
  final controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap:  FocusScope.of(context).unfocus,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chat header with back button and title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.arrow_back_ios),
                    ),
                    Text(
                      "${controller.studentNumber} - ${controller.studentName}",
                      style: AppFonts.IbmPlexSans.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.DarkGrey,
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        showTeacherContainer(context);
                      },
                      child: Image.asset(
                        'assets/images/vert_icon.png',
                        height: 25,
                        width: 25,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
              const Divider(),
              // Chat info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Text(
                  controller.title,
                  style: AppFonts.IbmPlexSans.copyWith(
                    color: AppColors.Blue,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // Chat messages list
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: Obx(() {
                    if (controller.getData.isEmpty) {
                      return const Center(
                        child: Text(""),
                      );
                    }

                    return ListView.builder(
                      controller: controller.scrollController, // Attach the scroll controller here
                      itemCount: controller.getData.length,
                      itemBuilder: (context, index) {
                        final message = controller.getData[index];
                        String? hexColor = controller.getData[index].sender?.color;
                        //print("type of ----${int.parse(message.sender?.color?.replaceFirst('#', ' ') ?? "")}");
                        print("type of ----${message.sender?.color?.replaceAll('#', '0xff')}");
                        String? avatarCo = message.sender?.color?.replaceAll('#', '0xff');
                        final bool isSent = message.sender_id == controller.senderId; // Assuming senderId 17 is the current user
                        //  DateTime showUptoDate = DateTime.parse(message.sent_at!.toString());
                        //  String formattedDateTime = DateFormat('HH:mm').format(showUptoDate);
                        // Parse the UTC time from sent_at

                        DateTime utcDateTime = DateTime.parse(message.sent_at!.toString());
                        //
                        DateTime tmtDateTime = utcDateTime.add(Duration(hours: 5, minutes: 30));
                        //
                        // String formattedDateTime = DateFormat('hh:mm a').format(tmtDateTime);
                        String formattedDateTime = DateFormat('hh:mm a').format(tmtDateTime);
                        print("Unknown COLOR : ${message.sender?.color}");
                        print("Unknown COLOR : ${message.sent_at.toString()}");
                        return buildChatMessage(
                          user: message.sender?.student_name?.toString() ?? "Unknown User",
                          message: message.message ?? "No message",
                          msgType: message.msg_type ?? "",
                          link: message.link ?? "",
                          isSent: isSent,
                          sentAt: formattedDateTime,
                          avatarColor: Color(int.parse(avatarCo ?? "0xFFFF49AE")),
                          // avatarColor: Color(message.sender?.color?.replaceAll('#', '0xff')),
                        );
                      },
                    );
                  }),
                ),
              ),
              // If an image or document is picked, display it above the TextField
              if (controller.pickedFile != null)
                if (controller.pickedFile != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
                    child: Column(
                      children: [
                        // Display the picked image or file
                        Obx(() {
                          if (controller.pickedFile.value != null) {
                            return Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: controller.pickedFileType.value == "image"
                                      ? Image.file(
                                          File(controller.pickedFile.value!.path),
                                          fit: BoxFit.contain,
                                        )
                                      : controller.pickedFileType.value == "pdf"
                                          ? Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.picture_as_pdf, size: 50, color: Colors.red),
                                                SizedBox(height: 5),
                                                Text(
                                                  controller.pickedFileName.value,
                                                  style: TextStyle(color: Colors.black),
                                                ),
                                              ],
                                            )
                                          : controller.pickedFileType.value == "docx"
                                              ? Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.description, size: 50, color: Colors.blue),
                                                    SizedBox(height: 5),
                                                    Text(
                                                      'DOCX: ${controller.pickedFileName.value}',
                                                      style: TextStyle(color: Colors.black),
                                                    ),
                                                  ],
                                                )
                                              : controller.pickedFileType.value == "doc"
                                                  ? Column(
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Icon(Icons.description, size: 50, color: Colors.green),
                                                        SizedBox(height: 5),
                                                        Text(
                                                          'DOC: ${controller.pickedFileName.value}',
                                                          style: TextStyle(color: Colors.black),
                                                        ),
                                                      ],
                                                    )
                                                  : SizedBox.shrink(), // If unknown file type
                                ),
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: IconButton(
                                    icon: Icon(Icons.close, color: Colors.red),
                                    onPressed: () {
                                      controller.clearPickedFile();
                                    },
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return const SizedBox.shrink(); // If no file is picked, show nothing
                          }
                        }),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                onTap: FocusScope.of(context).unfocus,
                                controller: controller.texController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30.0),
                                    borderSide: BorderSide.none,
                                  ),
                                  hintText: 'Reply ...',
                                  hintStyle: AppFonts.IbmPlexSans.copyWith(
                                    color: AppColors.blue2.withOpacity(0.4),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                controller.pickImageFromCamera();
                              },
                              child: Image.asset(
                                "assets/images/camera_icon.png",
                                height: 18,
                                width: 22,
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                controller.pickImageFromGallery();
                              },
                              child: Image.asset(
                                "assets/images/choose_image_icon.png",
                                height: 20,
                                width: 22,
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                controller.pickDocument();
                              },
                              child: Image.asset(
                                "assets/images/terms&co_logo.png",
                                height: 20,
                                width: 22,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              decoration: BoxDecoration(color: AppColors.Red, shape: BoxShape.circle),
                              child: Obx(() => IconButton(
                                    onPressed: controller.isTextNotEmpty.value
                                        ? () {
                                            print("value:: ${controller.isTextNotEmpty.value}");
                                            if (controller.pickedFile.value != null || controller.texController.text.isNotEmpty) {
                                              controller.messageSendOnlyOnce();
                                            }
                                          }
                                        : () {
                                            print("value:: ${controller.isTextNotEmpty.value}");
                                            if (controller.pickedFile.value != null) {
                                              controller.messageSendOnlyOnce();
                                            }
                                          }, // Disable based only on text
                                    icon: controller.isLoading.value ? CircularProgressIndicator(color: Colors.white) : const Icon(Icons.send),
                                    color: Colors.white,
                                  )),
                            )

                          ],
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  void showTeacherContainer(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Stack(
          children: [
            Positioned(
              right: 20,
              child: Material(
                borderRadius: BorderRadius.circular(16),
                elevation: 5,
                child: Container(
                  width: 300,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                    color: AppColors.green,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  'Available Teacher',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              onPressed: () {
                                Get.back();
                              },
                              icon: const Icon(Icons.close),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 1,
                        color: Colors.grey.shade300,
                      ),
                      ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: 250, // Adjust the height as needed
                          ),
                          child: Obx(
                            () {
                              return (controller.fiveMember != null && controller.fiveMember.isNotEmpty)
                                  ? ListView.builder(
                                      itemCount: controller.fiveMember.length,
                                      itemBuilder: (context, index) {
                                        print("-----------${controller.fiveMember[index].student_main_id.toString()}");
                                        print("-----------${controller.fiveMember[index].student_name.toString()}");
                                        return buildTeacherItem(
                                          controller.fiveMember[index].student_main_id.toString(),
                                          controller.fiveMember[index].student_name.toString(),
                                        );
                                      })
                                  : Center(
                                      child: Text(
                                      "No Teacher Available",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ));
                            },
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget buildTeacherItem(
    String name,
    String id,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: controller.getRandomColor(),
        child: const Icon(
          Icons.person,
          color: Colors.white,
        ),
      ),
      title: Text(
        "$id - $name",
        style: AppFonts.IbmPlexSans.copyWith(fontSize: 18, color: AppColors.blue2),
      ),
      onTap: () {
        Get.back(); // Handle teacher selection
      },
    );
  }

  Widget buildChatMessage({
    required String user,
    required String message,
    required bool isSent,
    required String sentAt,
    required String link,
    required String msgType,
    required Color avatarColor,
  }) {
    print("colorofAvatar${avatarColor}");

    print("colorofAvatar${isSent}");
    Color adjustedColor = Color(0xFF000000 | avatarColor.value);
    print("colorofAvatar${adjustedColor}");
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isSent)
            CircleAvatar(
              backgroundColor: adjustedColor,
              child: const Icon(
                Icons.person,
                color: Colors.white,
              ),
            ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!isSent)
                  Text(
                    user,
                    style: AppFonts.IbmPlexSans.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blue2,
                    ),
                  ),
                const SizedBox(height: 4),
                Container(
                  decoration: BoxDecoration(
                    color: isSent ? AppColors.Yellow : AppColors.lightgrey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Show the image if msgType is IMAGE
                      if (msgType == "IMAGE" && link.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              Get.context!,
                              MaterialPageRoute(
                                builder: (context) => ImagePreviewScreen(imageUrl: link),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.network(
                              fit: BoxFit.contain,
                              link, // Replace with your image URL
                              height: 200, // Set a fixed height for the image
                              errorBuilder: (context, error, stackTrace) {
                                return const Text('Error loading image');
                              },
                            ),
                          ),
                        ),

                      if (msgType == "PDF" && link.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            Get.toNamed(Routes.pdfViewer, arguments: {
                              "pdfUrl": link,
                              "type": msgType,
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.picture_as_pdf,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Open PDF',
                                  style: AppFonts.IbmPlexSans.copyWith(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // DOC file handling
                      if (msgType == "DOC" && link.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            controller.downloadFile(link, 'DOWNLOAD FROM EMESSENGER'); // Call the function to download and save the file
                            controller.openDocInGoogleDocs(link);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.greenAccent,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.description,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Open DOC',
                                  style: AppFonts.IbmPlexSans.copyWith(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // DOCX file handling
                      if (msgType == "DOCX" && link.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            controller.downloadFile(link, 'DOWNLOAD FROM EMESSENGER'); // Call the function to download and save the file
                            controller.openDocInGoogleDocs(link);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.file_copy_sharp,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Open DOCX',
                                  style: AppFonts.IbmPlexSans.copyWith(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      if (message.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            child: Text(
                              message,
                              softWrap: true,
                              style: AppFonts.IbmPlexSans.copyWith(
                                color: isSent ? AppColors.Blue : AppColors.blue2,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                //if (!isSent)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      sentAt,
                      style: AppFonts.IbmPlexSans.copyWith(
                        fontSize: 14,
                        color: AppColors.blue2.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
