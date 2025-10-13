// import 'dart:io';
//
// import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
// import 'package:e_messenger/app/routes/app_pages.dart';
// import 'package:e_messenger/app/utils/app_colors.dart';
// import 'package:e_messenger/app/utils/app_fonts.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
//
// import 'individual_chat_controller.dart';
//
// class IndividualChatScreen extends StatelessWidget {
//   IndividualChatScreen({Key? key}) : super(key: key);
//   final controller = Get.put(IndividualChatController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GestureDetector(
//         onTap: FocusScope.of(context).unfocus,
//         child: SafeArea(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       onPressed: () {
//                         Get.back();
//                       },
//                       icon: const Icon(Icons.arrow_back_ios),
//                     ),
//                     Text(
//                       "${controller.studentNumber} - ${controller.studentName}",
//                       style: AppFonts.IbmPlexSans.copyWith(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.DarkGrey,
//                       ),
//                     ),
//                     const Spacer(),
//                     GestureDetector(
//                       onTap: () {
//                         showTeacherContainer(context);
//                       },
//                       child: Image.asset(
//                         'assets/images/vert_icon.png',
//                         height: 25,
//                         width: 25,
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                   ],
//                 ),
//               ),
//               const Divider(),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                 child: Text(
//                   controller.title,
//                   // "Information regarding group chat duration for biology subject",
//                   style: AppFonts.IbmPlexSans.copyWith(
//                     color: AppColors.Blue,
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                   child: Obx(() {
//                     if (controller.getData.isEmpty) {
//                       return const Center(
//                         child: Text(""),
//                       );
//                     }
//                     return ListView.builder(
//                       controller: controller.scrollController,
//                       itemCount: controller.getData.length,
//                       itemBuilder: (context, index) {
//                         final message = controller.getData[index];
//                         final bool isSent = message.sender_id == controller.senderId; // Assuming senderId 17 is the current user
//                         //    DateTime showUptoDate = DateTime.parse(message.sent_at!.toString());
//                         //    String formattedDateTime = DateFormat('HH:mm').format(showUptoDate);
//                         DateTime utcDateTime = DateTime.parse(message.sent_at!.toString());
//
//                         DateTime tmtDateTime = utcDateTime.add(Duration(hours: 5, minutes: 30));
//
//                         String formattedDateTime = DateFormat('hh:mm a').format(tmtDateTime);
//                         print("-----colorcode${int.parse(message.senderDetails?.color?.replaceFirst('#', '0xff') ?? "0xFFFF49AE")}");
//                         return buildChatMessage(
//                           user: message.senderDetails?.student_name ?? "Unknown User",
//                           message: message.message ?? "No message",
//                           msgType: message.msg_type ?? "",
//                           color: Color(int.parse(message.senderDetails?.color?.replaceFirst('#', '0xff') ?? "0xFFFF49AE")),
//                           link: message.link ?? "",
//                           isSent: isSent,
//                           sentAt: formattedDateTime ?? '',
//                         );
//                       },
//                     );
//                   }),
//                 ),
//               ),
//               Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
//                     child: Column(
//                       children: [
//                         Obx(() {
//                           if (controller.pickedFile.value != null) {
//                             return Stack(
//                               children: [
//                                 Container(
//                                   width: double.infinity,
//                                   height: 120,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(color: Colors.grey),
//                                     borderRadius: BorderRadius.circular(10),
//                                   ),
//                                   child: controller.pickedFileType.value == "image"
//                                       ? Image.file(
//                                           File(controller.pickedFile.value!.path),
//                                           fit: BoxFit.contain,
//                                         )
//                                       : controller.pickedFileType.value == "pdf"
//                                           ? Column(
//                                               mainAxisAlignment: MainAxisAlignment.center,
//                                               children: [
//                                                 Icon(Icons.picture_as_pdf, size: 50, color: Colors.red),
//                                                 SizedBox(height: 5),
//                                                 Text(
//                                                   controller.pickedFileName.value,
//                                                   style: TextStyle(color: Colors.black),
//                                                 ),
//                                               ],
//                                             )
//                                           : controller.pickedFileType.value == "docx"
//                                               ? Column(
//                                                   mainAxisAlignment: MainAxisAlignment.center,
//                                                   children: [
//                                                     Icon(Icons.description, size: 50, color: Colors.blue),
//                                                     SizedBox(height: 5),
//                                                     Text(
//                                                       'DOCX: ${controller.pickedFileName.value}',
//                                                       style: TextStyle(color: Colors.black),
//                                                     ),
//                                                   ],
//                                                 )
//                                               : controller.pickedFileType.value == "doc"
//                                                   ? Column(
//                                                       mainAxisAlignment: MainAxisAlignment.center,
//                                                       children: [
//                                                         Icon(Icons.description, size: 50, color: Colors.green),
//                                                         SizedBox(height: 5),
//                                                         Text(
//                                                           'DOC: ${controller.pickedFileName.value}',
//                                                           style: TextStyle(color: Colors.black),
//                                                         ),
//                                                       ],
//                                                     )
//                                                   : SizedBox.shrink(), // If unknown file type
//                                 ),
//                                 Positioned(
//                                   right: 0,
//                                   top: 0,
//                                   child: IconButton(
//                                     icon: Icon(Icons.close, color: Colors.red),
//                                     onPressed: () {
//                                       controller.clearPickedFile();
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             );
//                           } else {
//                             return SizedBox.shrink(); // If no file is picked, show nothing
//                           }
//                         }),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: TextField(
//                                 onTap: FocusScope.of(context).unfocus,
//                                 controller: controller.texController,
//                                 onChanged: (text) {
//                                   print("text====>${text}");
//                                   if (text.contains("@") && !controller.isAtSymbolDetected) {
//                                     controller.isAtSymbolDetected = true; // Mark @ symbol as detected
//                                     showMember(context);
//                                   } else if (!text.contains("@") && controller.isAtSymbolDetected) {
//                                     controller.isAtSymbolDetected = false; // Reset the flag
//                                   }
//                                 },
//                                 decoration: InputDecoration(
//                                   filled: true,
//                                   fillColor: Colors.white,
//                                   contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(30.0),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   hintText: 'Reply ...',
//                                   hintStyle: AppFonts.IbmPlexSans.copyWith(
//                                     color: AppColors.blue2.withOpacity(0.4),
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                                 maxLines: 5, // This sets the maximum number of lines to 5
//                                 minLines: 1,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             GestureDetector(
//                               onTap: () {
//                                 controller.pickImageFromCamera();
//                               },
//                               child: Image.asset(
//                                 "assets/images/camera_icon.png",
//                                 height: 18,
//                                 width: 22,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             GestureDetector(
//                               onTap: () {
//                                 controller.pickImageFromGallery();
//                               },
//                               child: Image.asset(
//                                 "assets/images/choose_image_icon.png",
//                                 height: 20,
//                                 width: 22,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//
//                             // pick document and pdf file
//                             GestureDetector(
//                               onTap: () {
//                                 controller.pickDocument();
//                               },
//                               child: Image.asset(
//                                 "assets/images/terms&co_logo.png",
//                                 height: 20,
//                                 width: 22,
//                               ),
//                             ),
//                             const SizedBox(width: 10),
//                             Container(
//                               decoration: BoxDecoration(color: AppColors.Red, shape: BoxShape.circle),
//                               child: Obx(() => IconButton(
//                                     onPressed: controller.isTextNotEmpty.value
//                                         ? () {
//                                             print("value:: ${controller.isTextNotEmpty.value}");
//                                             if (controller.texController.text.isNotEmpty || controller.pickedFile.value != null) {
//                                               controller.isAtSymbolDetected = false;
//                                               controller.messageSendOnlyOnce(controller.selectedMsgId);
//                                             }
//                                           }
//                                         : () {
//                                             print("value:: ${controller.isTextNotEmpty.value}");
//                                             if (controller.pickedFile.value != null) {
//                                               controller.isAtSymbolDetected = false;
//                                               controller.messageSendOnlyOnce(controller.selectedMsgId);
//                                             }
//                                           }, // Disable when empty
//                                     icon: controller.isLoading.value ? CircularProgressIndicator(color: Colors.white) : const Icon(Icons.send),
//                                     color: Colors.white,
//                                   )),
//                             )
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void showTeacherContainer(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Stack(
//           children: [
//             Positioned(
//               right: 20,
//               child: Material(
//                 borderRadius: BorderRadius.circular(16),
//                 elevation: 5,
//                 child: Container(
//                   width: 300,
//                   padding: const EdgeInsets.symmetric(vertical: 10),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16),
//                     color: Colors.white,
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Container(
//                                   width: 10,
//                                   height: 10,
//                                   decoration: const BoxDecoration(
//                                     color: AppColors.green,
//                                     shape: BoxShape.circle,
//                                   ),
//                                 ),
//                                 const SizedBox(
//                                   width: 10,
//                                 ),
//                                 const Text(
//                                   'Available Teacher',
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             IconButton(
//                               onPressed: () {
//                                 Get.back();
//                               },
//                               icon: const Icon(Icons.close),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         height: 1,
//                         color: Colors.grey.shade300,
//                       ),
//                       ConstrainedBox(
//                           constraints: const BoxConstraints(
//                             maxHeight: 250, // Adjust the height as needed
//                           ),
//                           child: controller.fiveMemberIndivdualList.isNotEmpty
//                               ? ListView.builder(
//                                   itemCount: controller.fiveMemberIndivdualList.length,
//                                   itemBuilder: (context, index) {
//                                     return buildTeacherItem(
//                                       controller.fiveMemberIndivdualList[index].student_main_id.toString(),
//                                       controller.fiveMemberIndivdualList[index].student_name.toString(),
//                                     );
//                                   })
//                               : const Center(
//                                   child: Text(
//                                   "No Teacher Available",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ))
//
//                           ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void showMember(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true, // Allow custom height
//       builder: (BuildContext context) {
//         return Container(
//           height: MediaQuery.of(context).size.height / 2, // Half screen height
//
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(16),
//               topRight: Radius.circular(16),
//             ),
//           ),
//           child: Column(
//             children: [
//               ConstrainedBox(
//                 constraints: BoxConstraints(
//                   maxHeight: MediaQuery.of(context).size.height / 2.2, // Ensure the bottom sheet doesn't overlap too much with the keyboard
//                 ),
//                 child: controller.groupMemeber.isNotEmpty
//                     ? ListView.builder(
//                         itemCount: controller.groupMemeber.length,
//                         itemBuilder: (context, index) {
//                           return ListTile(
//                             title: Text(controller.groupMemeber[index].student_name ?? ''),
//                             onTap: () {
//                               controller.selectedMsgId = controller.groupMemeber[index].student_main_id.toString() ?? '';
//                               controller.texController.text = '@${controller.groupMemeber[index].student_name.toString()} ';
//                               Navigator.pop(context); // Close the bottom sheet
//                             },
//                           );
//                         },
//                       )
//                     : Center(
//                         child: Text(
//                           "No Member Available",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget buildTeacherItem(
//     String name,
//     String id,
//   ) {
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundColor: controller.getRandomColor(),
//         child: const Icon(
//           Icons.person,
//           color: Colors.white,
//         ),
//       ),
//       title: Text(
//         "$id - $name",
//         style: AppFonts.IbmPlexSans.copyWith(fontSize: 18, color: AppColors.blue2),
//       ),
//       onTap: () {
//         Get.back(); // Handle teacher selection
//       },
//     );
//   }
//
//   Widget buildChatMessage({
//     required String user,
//     required String message,
//     required bool isSent,
//     required String sentAt,
//     required String link,
//     required String msgType,
//     required Color color,
//   }) {
//     print("Messsage type====>${msgType}");
//     print("Color type====>${color}");
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
//       child: Row(
//         mainAxisAlignment: isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
//         children: [
//           if (!isSent)
//             CircleAvatar(
//               backgroundColor: color,
//               child: const Icon(
//                 Icons.person,
//                 color: Colors.white,
//               ),
//             ),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
//               children: [
//                 if (!isSent)
//                   Text(
//                     user,
//                     style: AppFonts.IbmPlexSans.copyWith(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.blue2,
//                     ),
//                   ),
//                 const SizedBox(height: 4),
//                 Container(
//                   //padding: const EdgeInsets.all(12.0),
//                   decoration: BoxDecoration(
//                     color: isSent ? AppColors.Yellow : AppColors.lightgrey,
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Image file handling
//                       if (msgType == "IMAGE" && link.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               Get.context!,
//                               MaterialPageRoute(
//                                 builder: (context) => ImagePreviewScreen(imageUrl: link),
//                               ),
//                             );
//                           },
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(5),
//                             child: Image.network(
//                               link,
//                               fit: BoxFit.contain,
//                               height: 200,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return const Text('Error loading image');
//                               },
//                             ),
//                           ),
//                         ),
//
//                       // PDF file handling
//                       if (msgType == "PDF" && link.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             Get.toNamed(Routes.pdfViewer, arguments: {
//                               "pdfUrl": link,
//                               "type": msgType,
//                             });
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               color: Colors.red,
//                               borderRadius: BorderRadius.circular(5),
//                             ),
//                             child: Row(
//                               children: [
//                                 const Icon(
//                                   Icons.picture_as_pdf,
//                                   color: Colors.white,
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Text(
//                                   'Open PDF',
//                                   style: AppFonts.IbmPlexSans.copyWith(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                       // DOC file handling
//                       if (msgType == "DOC" && link.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             controller.downloadFile(link, 'DOWNLOAD FROM EMESSENGER'); // Call the function to download and save the file
//                             controller.openDocInGoogleDocs(link);
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               color: Colors.greenAccent,
//                               borderRadius: BorderRadius.circular(5),
//                             ),
//                             child: Row(
//                               children: [
//                                 const Icon(
//                                   Icons.description,
//                                   color: Colors.white,
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Text(
//                                   'Open DOC',
//                                   style: AppFonts.IbmPlexSans.copyWith(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                       // DOCX file handling
//                       if (msgType == "DOCX" && link.isNotEmpty)
//                         GestureDetector(
//                           onTap: () {
//                             //    Get.toNamed(Routes.docViewer, arguments: {
//                             //      "pdfUrl": link,
//                             //      "type": msgType,
//                             //    });
//                             controller.downloadFile(link, 'DOWNLOAD FROM EMESSENGER'); // Call the function to download and save the file
//                             controller.openDocInGoogleDocs(link);
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.all(8.0),
//                             decoration: BoxDecoration(
//                               color: Colors.blueAccent,
//                               borderRadius: BorderRadius.circular(5),
//                             ),
//                             child: Row(
//                               children: [
//                                 const Icon(
//                                   Icons.file_copy_sharp,
//                                   color: Colors.white,
//                                 ),
//                                 const SizedBox(width: 8),
//                                 Text(
//                                   'Open DOCX',
//                                   style: AppFonts.IbmPlexSans.copyWith(
//                                     color: Colors.white,
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//
//                       // Show the message text if it is not empty
//                       if (message.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Text(
//                             message,
//                             softWrap: true,
//                             style: AppFonts.IbmPlexSans.copyWith(
//                               color: isSent ? AppColors.Blue : AppColors.blue2,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 //      if (!isSent)
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Text(
//                       sentAt,
//                       style: AppFonts.IbmPlexSans.copyWith(
//                         fontSize: 14,
//                         color: AppColors.blue2.withOpacity(0.4),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// updated code today
import 'dart:io';

import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
import 'package:e_messenger/app/utils/app_colors.dart';
import 'package:e_messenger/app/utils/app_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import 'individual_chat_controller.dart';

class IndividualChatScreen extends StatelessWidget {
  IndividualChatScreen({Key? key}) : super(key: key);
  final controller = Get.put(IndividualChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(), // fixed
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====== Header ======
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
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
                    const Spacer(),
                    GestureDetector(
                      onTap: () => showTeacherContainer(context),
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
              const Divider(height: 1),

              // ====== Title / Thread description ======
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
                child: Text(
                  controller.title,
                  style: AppFonts.IbmPlexSans.copyWith(
                    color: AppColors.Blue,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // ====== Messages ======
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
                      controller: controller.scrollController,
                      itemCount: controller.getData.length,
                      itemBuilder: (context, index) {
                        final m = controller.getData[index];

                        final isSent = m.sender_id == controller.senderId;

                        // sent_at may be ISO; show local readable time
                        DateTime t =
                            DateTime.tryParse(m.sent_at?.toString() ?? "")
                                    ?.toLocal() ??
                                DateTime.now();
                        final formatted = DateFormat('hh:mm a').format(t);

                        final colorHex =
                            (m.senderDetails?.color ?? "#FF49AE").toString();
                        Color avatarColor;
                        try {
                          avatarColor = Color(
                              int.parse(colorHex.replaceFirst('#', '0xff')));
                        } catch (_) {
                          avatarColor = AppColors.blue2;
                        }

                        return GetBuilder<IndividualChatController>(
                          builder: (controller) {
                            return buildChatMessage(
                              user: m.senderDetails?.student_name?.toString() ??
                                  "Unknown User",
                              message: m.message ?? "",
                              msgType: m.msg_type ?? "TEXT",
                              link: m.link ?? "",
                              isSent: isSent,
                              sentAt: formatted,
                              color: avatarColor,
                            );
                          },
                        );
                      },
                    );
                  }),
                ),
              ),


              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
                child: Column(
                  children: [
                    // Picked file preview (Rx)
                    Obx(() {
                      if (controller.pickedFile.value == null) {
                        return const SizedBox.shrink();
                      }
                      return Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 120,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: _buildPickedPreview(),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: IconButton(
                              icon: const Icon(Icons.close, color: Colors.red),
                              onPressed: controller.clearPickedFile,
                            ),
                          ),
                        ],
                      );
                    }),
                    const SizedBox(height: 8),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller.texController,
                            onChanged: (text) {
                              if (text.contains("@") &&
                                  !controller.isAtSymbolDetected) {
                                if (controller.groupMemeber.isNotEmpty) {
                                  controller.isAtSymbolDetected = true;
                                  showMember(context);
                                }
                              } else if (!text.contains("@") &&
                                  controller.isAtSymbolDetected) {
                                controller.isAtSymbolDetected = false;
                              }
                            },
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 15),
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
                            maxLines: 5,
                            minLines: 1,
                          ),
                        ),
                        const SizedBox(width: 10),

                        // Camera
                        GestureDetector(
                          onTap: controller.pickImageFromCamera,
                          child: Image.asset("assets/images/camera_icon.png",
                              height: 18, width: 22),
                        ),
                        const SizedBox(width: 10),

                        // Gallery
                        GestureDetector(
                          onTap: controller.pickImageFromGallery,
                          child: Image.asset(
                              "assets/images/choose_image_icon.png",
                              height: 20,
                              width: 22),
                        ),
                        const SizedBox(width: 10),

                        // Docs
                        GestureDetector(
                          onTap: controller.pickDocument,
                          child: Image.asset("assets/images/terms&co_logo.png",
                              height: 20, width: 22),
                        ),
                        const SizedBox(width: 10),

                        // Send (Rx)
                        Obx(() => Container(
                              decoration: const BoxDecoration(
                                  color: AppColors.Red, shape: BoxShape.circle),
                              child: IconButton(
                                onPressed: (controller.isTextNotEmpty.value ||
                                        controller.pickedFile.value != null)
                                    ? controller.send
                                    : null,
                                icon: (controller.isSending.value ||
                                        controller.isLoadingUpload.value)
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white),
                                      )
                                    : const Icon(Icons.send,
                                        color: Colors.white),
                              ),
                            )),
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

  // ====== Teacher popover (available list) ======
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
                                    decoration: const BoxDecoration(
                                        color: AppColors.green,
                                        shape: BoxShape.circle)),
                                const SizedBox(width: 10),
                                const Text('Available Teacher',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                            IconButton(
                                onPressed: () => Get.back(),
                                icon: const Icon(Icons.close)),
                          ],
                        ),
                      ),
                      Container(height: 1, color: Colors.grey.shade300),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 250),
                        child: controller.fiveMemberIndivdualList.isNotEmpty
                            ? ListView.builder(
                                itemCount:
                                    controller.fiveMemberIndivdualList.length,
                                itemBuilder: (context, index) {
                                  final item =
                                      controller.fiveMemberIndivdualList[index];
                                  // FIX: parameter order id, name
                                  return buildTeacherItem(
                                      item.student_main_id.toString(),
                                      item.student_name.toString());
                                },
                              )
                            : const Center(
                                child: Text(
                                  "No Teacher Available",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                      ),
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

  // ====== @mention bottom sheet ======
  void showMember(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height / 2,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Select student for private message",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height / 2.2),
                  child: controller.groupMemeber.isNotEmpty
                      ? ListView.builder(
                          itemCount: controller.groupMemeber.length,
                          itemBuilder: (context, index) {
                            final gm = controller.groupMemeber[index];
                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor: controller.getRandomColor(),
                                child: const Icon(Icons.person, color: Colors.white),
                              ),
                              title: Text(
                                  "${gm.student_name} - ${gm.student_number}" ??
                                      ''),
                              onTap: () {
                                controller.selectedMsgId =
                                    gm.student_main_id?.toString() ?? '';
                                controller.texController.text =
                                    '@${gm.student_name ?? ""} ';
                                controller.texController.selection =
                                    TextSelection.fromPosition(
                                  TextPosition(
                                      offset:
                                          controller.texController.text.length),
                                );
                                print("Selected student_main_id: ${controller.selectedMsgId}");
                                Navigator.pop(context);
                              },
                            );
                          },
                        )
                      : const Center(
                          child: Text("No Member Available",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold)),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ====== List item builders ======
  Widget buildTeacherItem(String id, String name) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: controller.getRandomColor(),
        child: const Icon(Icons.person, color: Colors.white),
      ),
      title: Text("$id - $name",
          style: AppFonts.IbmPlexSans.copyWith(
              fontSize: 18, color: AppColors.blue2)),
      onTap: () => Get.back(),
    );
  }

  Widget buildChatMessage({
    required String user,
    required String message,
    required bool isSent,
    required String sentAt,
    required String link,
    required String msgType,
    required Color color,
  }) {

    print("msgType:::$msgType");
    final maxBubbleWidth = MediaQuery.sizeOf(Get.context!).width * 0.78;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment:
            isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isSent)
            CircleAvatar(
              backgroundColor: color,
              child: const Icon(Icons.person, color: Colors.white),
            ),
          if (!isSent) const SizedBox(width: 8),

          // Use Flexible so this column shrinks instead of overflowing
          Expanded(
            child: Column(
              crossAxisAlignment:
                  isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!isSent)
                  Text(
                    user,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: AppFonts.IbmPlexSans.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blue2,
                    ),
                  ),
                const SizedBox(height: 4),

                // Constrain the bubble width
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSent ? AppColors.Yellow : AppColors.lightgrey,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🖼️ IMAGE MESSAGE
                        if (msgType.toUpperCase() == "IMAGE" && link.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                Get.context!,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ImagePreviewScreen(imageUrl: link),
                                ),
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: Image.network(
                                link,
                                fit: BoxFit.cover,
                                height: 200,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Text('Error loading image');
                                },
                              ),
                            ),
                          ),

                        // 🎥 VIDEO MESSAGE (shows generated thumbnail)
                        if (msgType.toUpperCase() == "VIDEO" && link.isNotEmpty)
                          FutureBuilder<String?>(
                            future: _generateVideoThumbnail(link),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const SizedBox(
                                    height: 200,
                                    child: Center(
                                        child: CircularProgressIndicator()));
                              }
                              final thumbPath = snapshot.data;
                              return GestureDetector(
                                onTap: () {
                                  controller.openDocInGoogleDocs(link);
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: thumbPath != null
                                          ? Image.file(
                                              File(thumbPath),
                                              fit: BoxFit.cover,
                                              height: 200,
                                              width: double.infinity,
                                            )
                                          : Container(
                                              height: 200,
                                              color: Colors.black12,
                                              child: const Icon(Icons.videocam,
                                                  color: Colors.white,
                                                  size: 60),
                                            ),
                                    ),
                                    const Icon(Icons.play_circle_fill,
                                        color: Colors.white, size: 60),
                                  ],
                                ),
                              );
                            },
                          ),

                        // 🎧 AUDIO MESSAGE (waveform-style tile)
                        if (msgType.toUpperCase() == "AUDIO" && link.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              controller.openDocInGoogleDocs(link);
                            },
                            child: Container(
                              margin: const EdgeInsets.all(8.0),
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: Colors.deepOrangeAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.audiotrack,
                                      color: Colors.white, size: 28),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _getFileLabel(link, msgType),
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 14),
                                    ),
                                  ),
                                  const Icon(Icons.play_arrow,
                                      color: Colors.white, size: 30),
                                ],
                              ),
                            ),
                          ),

                        // 📄 OTHER FILE TYPES
                        if (msgType.toUpperCase() != "IMAGE" &&
                            msgType.toUpperCase() != "VIDEO" &&
                            msgType.toUpperCase() != "AUDIO" &&
                            link.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              controller.downloadFile(
                                  link, 'DOWNLOAD FROM EMESSENGER');
                              controller.openDocInGoogleDocs(link);
                            },
                            child: Container(
                              margin: const EdgeInsets.all(8.0),
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: _getFileColor(msgType),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _getFileIcon(msgType),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      _getFileLabel(link, msgType),
                                      overflow: TextOverflow.ellipsis,
                                      style: AppFonts.IbmPlexSans.copyWith(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (message.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              message,
                              softWrap: true,
                              style: AppFonts.IbmPlexSans.copyWith(
                                color:
                                    isSent ? AppColors.Blue : AppColors.blue2,
                                fontSize: 14,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      sentAt,
                      style: AppFonts.IbmPlexSans.copyWith(
                        fontSize: 12,
                        color: AppColors.blue2.withOpacity(0.5),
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

  /// Generate video thumbnail and cache locally
  Future<String?> _generateVideoThumbnail(String videoUrl) async {
    try {
      final tempDir = await getTemporaryDirectory();
      // String localPath = videoUrl;
      //
      // // Check if it's a network URL
      // if (videoUrl.startsWith('http')) {
      //   final uri = Uri.parse(videoUrl);
      //   final httpClient = HttpClient();
      //   final request = await httpClient.getUrl(uri);
      //   final response = await request.close();
      //
      //   if (response.statusCode == 200) {
      //     final bytes = await consolidateHttpClientResponseBytes(response);
      //     final tempFile = File('${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.mp4');
      //     await tempFile.writeAsBytes(bytes);
      //     localPath = tempFile.path;
      //   } else {
      //     debugPrint("❌ Failed to download video: ${response.statusCode}");
      //     return null;
      //   }
      // }
      final thumbPath = await VideoThumbnail.thumbnailFile(
        video: videoUrl,
        thumbnailPath: tempDir.path,
        imageFormat: ImageFormat.JPEG,
        maxHeight: 200,
        quality: 75,
      );
      return thumbPath;
    } catch (e) {
      debugPrint("Thumbnail generation failed: $e");
      return null;
    }
  }

  /// Returns a color based on file type
  Color _getFileColor(String msgType) {
    switch (msgType.toUpperCase()) {
      case 'PDF':
        return Colors.redAccent;
      case 'DOC':
      case 'DOCX':
        return Colors.blueAccent;
      case 'XLS':
      case 'XLSX':
        return Colors.green;
      case 'PPT':
      case 'PPTX':
        return Colors.orange;
      case 'VIDEO':
        return Colors.purple;
      case 'ZIP':
      case 'RAR':
        return Colors.brown;
      default:
        return Colors.grey; // fallback for unknown types
    }
  }

  /// Returns an icon widget based on file type
  Widget _getFileIcon(String msgType) {
    switch (msgType.toUpperCase()) {
      case 'PDF':
        return const Icon(Icons.picture_as_pdf, color: Colors.white);
      case 'DOC':
      case 'DOCX':
        return const Icon(Icons.description, color: Colors.white);
      case 'XLS':
      case 'XLSX':
        return const Icon(Icons.table_chart, color: Colors.white);
      case 'PPT':
      case 'PPTX':
        return const Icon(Icons.slideshow, color: Colors.white);
      case 'VIDEO':
        return const Icon(Icons.videocam, color: Colors.white);
      case 'ZIP':
      case 'RAR':
        return const Icon(Icons.archive, color: Colors.white);
      default:
        return const Icon(Icons.insert_drive_file, color: Colors.white);
    }
  }

  /// Returns a clean file label (file name)
  String _getFileLabel(String link, String msgType) {
    try {
      final uri = Uri.parse(link);
      final fileName =
          uri.pathSegments.isNotEmpty ? uri.pathSegments.last : 'File';
      return fileName;
    } catch (_) {
      return msgType;
    }
  }

  // ====== Picked file preview widget ======
  Widget _buildPickedPreview() {
    if (controller.pickedFileType.value == "image") {
      return Image.file(File(controller.pickedFile.value!.path),
          fit: BoxFit.contain);
    }
    if (controller.pickedFileType.value == "pdf") {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.picture_as_pdf, size: 50, color: Colors.red),
          const SizedBox(height: 5),
          Text(controller.pickedFileName.value,
              style: const TextStyle(color: Colors.black)),
        ],
      );
    }
    if (controller.pickedFileType.value == "docx") {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.description, size: 50, color: Colors.blue),
          const SizedBox(height: 5),
          Text('DOCX: ${controller.pickedFileName.value}',
              style: const TextStyle(color: Colors.black)),
        ],
      );
    }
    if (controller.pickedFileType.value == "doc") {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.description, size: 50, color: Colors.green),
          const SizedBox(height: 5),
          Text('DOC: ${controller.pickedFileName.value}',
              style: const TextStyle(color: Colors.black)),
        ],
      );
    }

    // 🎬 Video file thumbnail preview
    if (controller.pickedFileType.value == "video") {
      return FutureBuilder<String?>(
        future: _generateVideoThumbnail(controller.pickedFile.value!.path),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || snapshot.data == null) {
            return const Icon(Icons.videocam, size: 50, color: Colors.grey);
          }
          return Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(snapshot.data!),
                  fit: BoxFit.cover,
                  height: 120,
                  width: double.infinity,
                ),
              ),
              const Icon(Icons.play_circle_fill,
                  color: Colors.white, size: 50), // Overlay play icon
            ],
          );
        },
      );
    }

    return const SizedBox.shrink();
  }
}

class _FileChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;
  final IconData icon;

  const _FileChip(
      {required this.label,
      required this.color,
      required this.onTap,
      required this.icon,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration:
            BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(label,
                style: AppFonts.IbmPlexSans.copyWith(
                    color: Colors.white, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
