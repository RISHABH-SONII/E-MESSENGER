// import 'dart:io';
//
// import 'package:e_messenger/app/modules/detail_screen/detail_screen_controller.dart';
// import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
// import 'package:e_messenger/app/utils/app_colors.dart';
// import 'package:e_messenger/app/utils/app_fonts.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:get/get.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
//
// class DetailScreenPage extends StatelessWidget {
//   DetailScreenPage({Key? key}) : super(key: key);
//
//   DetailScreenController controller = Get.put(DetailScreenController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         leading: IconButton(
//             onPressed: Get.back,
//             icon: const Icon(
//               Icons.arrow_back_ios_new,
//               size: 18,
//             )),
//         title: //Text('Details'),
//             Text('${controller.scholorNo} - ${controller.studentName}', style: AppFonts.IbmPlexSans.copyWith(fontSize: 19, fontWeight: FontWeight.w600, color: AppColors.DarkGrey)),
//         centerTitle: false,
//       ),
//       body: SingleChildScrollView(
//         child: Obx(
//           () => Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                   padding: const EdgeInsets.only(left: 18.0, top: 10, right: 18),
//                   child: Text(
//                     controller.msgItem?.msg_detail?.subject_text ?? "",
//                     style: AppFonts.IbmPlexSans.copyWith(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.Blue,
//                     ),
//                   )),
//               SizedBox(height: 5),
//               Padding(
//                   padding: const EdgeInsets.only(left: 18.0, bottom: 5, right: 18),
//                   child: Text(
//                     'Show Up to: ${controller.formatDate(controller.msgItem?.msg_detail?.show_upto ?? "")}',
//                     //'Show upto',
//                     style: AppFonts.PublicaSans.copyWith(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w300,
//                       color: AppColors.grey,
//                     ),
//                   )),
//               SizedBox(
//                   height: 1500,
//                   child: controller.showLoader.value
//                       ? Center(
//                           child: CircularProgressIndicator(
//                           color: Colors.pink,
//                           backgroundColor: Colors.white,
//                         ))
//                       : controller.msgBodyList != null || controller.msgBodyList.isNotEmpty
//                           ? ListView.builder(
//                               physics: const NeverScrollableScrollPhysics(),
//                               itemCount: controller.msgBodyList.value.length,
//                               shrinkWrap: true,
//                               itemBuilder: (context, index) {
//                                 final item = controller.msgBodyList[index];
//                                 print("item::: ${item.msg_type}");
//                                 print("option:::::::: ${controller.msgBodyList[index].data}");
//                                 if (item.msg_type == 'IMAGE-DISPLAY' || item.msg_type == 'IMAGE-GROUPCHAT' || item.msg_type == 'IMAGE-INDIVIDUALCHAT' || item.msg_type == 'IMAGE-INPUT') {
//                                   return buildImageItem(index);
//                                 } else if (item.msg_type == 'YOUTUBE-DISPLAY' || item.msg_type == 'YOUTUBE-INPUT' || item.msg_type == 'YOUTUBE-GROUPCHAT' || item.msg_type == 'YOUTUBE-INDIVIDUALCHAT') {
//                                   return buildYoutubeItem(index);
//                                 } else if (item.msg_type == 'TEXTAREA-INPUT' || item.msg_type == 'TEXTAREA-DISPLAY' || item.msg_type == 'TEXTAREA-GROUPCHAT' || item.msg_type == 'TEXTAREA-INDIVIDUALCHAT') {
//                                   return buildTextAreaInput(index);
//                                 } else if (item.msg_type == 'TEXTBOX-INPUT' || item.msg_type == 'TEXTBOX-INDIVIDUALCHAT' || item.msg_type == 'TEXTBOX-GROUPCHAT' || item.msg_type == 'TEXTBOX-DISPLAY') {
//                                   return buildTextbox(index);
//                                 } else if (item.msg_type == 'OPTION-INPUT' || item.msg_type == 'OPTION-INDIVIDUALCHAT' || item.msg_type == 'OPTION-GROUPCHAT' || item.msg_type == 'OPTION-DISPLAY') {
//                                   return buildOptionInputItem(index);
//                                 } else if (item.msg_type == 'CHECKBOX-INPUT' || item.msg_type == 'CHECKBOX-DISPLAY' || item.msg_type == 'CHECKBOX-INDIVIDUALCHAT' || item.msg_type == 'CHECKBOX-GROUPCHAT') {
//                                   return buildCheckboxItem(index);
//                                 } else if (item.msg_type == 'VIDEO') {
//                                   return buildVideoItem(index);
//                                 } else if (item.msg_type == 'LINK-DISPLAY' || item.msg_type == 'LINK-GROUPCHAT' || item.msg_type == 'LINK-INDIVIDUALCHAT' || item.msg_type == 'LINK-INPUT') {
//                                   return buildLinkItem(index);
//                                 } else if (item.msg_type == 'TITLE-DISPLAY' || item.msg_type == 'TITLE-GROUPCHAT' || item.msg_type == 'TITLE-INDIVIDUALCHAT' || item.msg_type == 'TITLE-INPUT') {
//                                   return buildTitleItem(index);
//                                 } else if (item.msg_type == 'TEXT-DISPLAY' || item.msg_type == 'TEXT-GROUPCHAT' || item.msg_type == 'TEXT-INDIVIDUALCHAT' || item.msg_type == 'TEXT-INPUT') {
//                                   return buildHtmlTextItem(index); // New function for HTML content
//                                 } else if (item.msg_type == 'FILE-INPUT' || item.msg_type == 'FILE-GROUPCHAT' || item.msg_type == 'FILE-INDIVIDUALCHAT' || item.msg_type == 'FILE-DISPLAY') {
//                                   return buildFileInput(index); // New widget for file input
//                                 } else if (item.msg_type == 'CAMERA-INPUT' || item.msg_type == 'CAMERA-GROUPCHAT' || item.msg_type == 'CAMERA-INDIVIDUALCHAT' || item.msg_type == 'CAMERA-DISPLAY') {
//                                   return buildCameraInput(index); // New widget for camera input
//                                 } else {
//                                   return Container();
//                                 }
//                               },
//                             )
//                           : Center(child: Text("No data"))),
//               controller.msgItem?.msg_detail?.is_reply_required_any == 1
//                   ? Container(
//                       child: Padding(
//                         padding: const EdgeInsets.only(bottom: 40.0),
//                         child: GetBuilder<DetailScreenController>(
//                           builder: (controller) {
//                             return Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: ElevatedButton(
//                                 onPressed: () {
//                                   if (controller.isReply == 0) {
//                                     controller.sendReply();
//                                   }
//                                   // Handle Send Reply action
//                                 },
//                                 child: Text(
//                                   'Send Reply',
//                                   style: AppFonts.IbmPlexSans.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
//                                 ),
//                                 style: ElevatedButton.styleFrom(backgroundColor: controller.isReply == 0 ? AppColors.red : Colors.grey),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     )
//                   : Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Container(
//                         height: 1,
//                       )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
// // for image
//   Widget buildImageItem(int index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Text(
//                 controller.msgBodyList[index].data?[index].data_text?.title ?? 'Title',
//                 style: AppFonts.IbmPlexSans.copyWith(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 Get.context!,
//                 MaterialPageRoute(
//                   builder: (context) => ImagePreviewScreen(imageUrl: controller.msgBodyList[index].data?[index].data_text!.link ?? ""),
//                 ),
//               );
//             },
//             child: Container(
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey)),
//               height: 180,
//               child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     controller.msgBodyList[index].data?[index].data_text!.link ?? "",
//                     width: double.infinity,
//                     fit: BoxFit.contain,
//                   )),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// // // for youtube
//   Widget buildYoutubeItem(index) {
//     var videoUrl = controller.msgBodyList[index].data?[index].data_text?.link;
//     print("::: ${videoUrl}");
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
//       child: Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 if (videoUrl != null && videoUrl.isNotEmpty) {
//                   launchURL(videoUrl); // Open YouTube link when tapped
//                 }
//               },
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(15),
//                 child: Container(
//                   child: Image.network(
//                     'https://img.youtube.com/vi/${extractVideoId(videoUrl ?? "")}/hqdefault.jpg',
//                     height: 180,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       print("rrrrrr ${error}");
//                       return Container(
//                         color: Colors.black,
//                         child: Center(
//                           child: Image.network(
//                             "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAUlFOxGAxkxairx9qfOn5FrGdudFXFt8UIw&s",
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 8.0),
//               child: Text(
//                 controller.msgBodyList[index].data?[index].data_text?.title ?? 'YouTube Video',
//                 style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.bold, fontSize: 13),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: GestureDetector(
//                 onTap: () {
//                   if (videoUrl != null && videoUrl.isNotEmpty) {
//                     launchURL(videoUrl); // Open YouTube link when tapped
//                   }
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade300),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(
//                           "assets/images/youtube.png",
//                           height: 30,
//                         ),
//                         SizedBox(width: 5),
//                         Text(
//                           "View YouTube",
//                           style: AppFonts.IbmPlexSans.copyWith(fontSize: 13, color: AppColors.grey),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// // Extract video ID from YouTube URL
//
//   String? extractVideoId(String url) {
//     final Uri uri = Uri.parse(url);
//     if (uri.host.contains('youtube.com')) {
//       return uri.queryParameters['v'] ?? '';
//     } else if (uri.host.contains('youtu.be')) {
//       return uri.pathSegments.last;
//     }
//     return '';
//   }
//
// // To open the YouTube link in a browser
//   void launchURL(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   // for text box
//   Widget buildTextbox(index) {
//     return ListView.builder(
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: controller.textBoxList.length,
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//           child: Column(
//             children: [
//               // Input 1
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Text(
//                     " ${controller.msgBodyList[index].data?[index].data_text!.title}",
//                     style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
//                   ),
//                   controller.msgBodyList[index].data?[index].is_reply_required == 1
//                       ? Text(
//                           "*",
//                           style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                         )
//                       : Container()
//                 ],
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: TextField(
//                   controller: controller.inputOneController,
//                   decoration: InputDecoration(
//                       hintText: controller.msgBodyList[index].data?[index].data_text?.placeholder,
//                       filled: true,
//                       fillColor: Colors.white, // Background color of the TextField
//                       contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12), // Rounded corners
//                         borderSide: BorderSide.none, // Remove border lines
//                       ),
//                       enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300))),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   //  option- input can select one
//   Widget buildOptionInputItem(int index) {
//     final options = controller.msgBodyList[index].data?[index].data_text?.options ?? [];
//     controller.selectedIndex = 0.obs; // Track the selected index
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(controller.msgBodyList[index].data?[index].data_text?.title ?? "", style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600)),
//               controller.msgBodyList[index].data?[index].is_reply_required == 1
//                   ? Text(
//                       "*",
//                       style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                     )
//                   : Container()
//             ],
//           ),
//           const SizedBox(height: 10),
//           Obx(() => Column(
//                 children: List.generate(options.length, (i) {
//                   return GestureDetector(
//                     onTap: () {
//                       controller.selectedIndex.value = i; // Update the selected index
//                       print("button value ${controller.selectedIndex}");
//
//                       controller.selectOptions[index] = options[i].option ?? ''; // Store the selected option value
//                       print("Selected option for index $index: ${controller.selectOptions[index]}");
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         children: [
//                           Container(
//                             margin: const EdgeInsets.only(right: 8.0),
//                             height: 12, // Height of the small container
//                             width: 12, // Width of the small container
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: controller.selectedIndex.value == i ? Colors.green : Colors.transparent,
//                               border: Border.all(color: Colors.green),
//                             ),
//                           ),
//                           Expanded(
//                             child: Text(
//                               options[i].option ?? '',
//                               style: AppFonts.PublicaSans.copyWith(
//                                 fontSize: 15,
//                                 color: controller.selectedIndex.value == i ? AppColors.Blue : AppColors.grey,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }),
//               )),
//         ],
//       ),
//     );
//   }
//
//   List<Map<String, dynamic>> selectedValues = [];
//   List<Map<String, dynamic>> selectedCheckboxes = [];
//
//   // for check box can selct multiple option
//   Widget buildCheckboxItem(int index) {
//     final options = controller.msgBodyList[index].data?[index].data_text?.options ?? [];
//     controller.checkBoxOptions = List<bool>.filled(options.length, false).obs;
//
//     return ListView.builder(
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: controller.checkBoxList.length,
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Text(controller.msgBodyList[index].data?[index].data_text?.title ?? "", style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600)),
//                   controller.msgBodyList[index].data?[index].is_reply_required == 1
//                       ? Text(
//                           "*",
//                           style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                         )
//                       : Container()
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Obx(() => Column(
//                     children: List.generate(options.length, (i) {
//                       return Row(
//                         children: [
//                           Expanded(
//                             child: CheckboxListTile(
//                               value: controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect,
//                               title: Text(
//                                 options[i].option ?? '',
//                                 style: AppFonts.PublicaSans.copyWith(
//                                   fontSize: 15,
//                                   color: controller.checkBoxOptions[i] ? AppColors.Blue : AppColors.grey,
//                                 ),
//                               ),
//                               onChanged: (value) {
//                                 controller.checkBoxOptions[index] = value ?? false;
//                                 //controller.checkBoxOptions[i] = value ?? false;
//                                 controller.checkBoxOptions.refresh();
//
//                                 controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect = !(controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect ?? false);
//                                 // controller.checkBoxOptions[i] = !controller.checkBoxOptions[i];
//                                 // controller.selectOptions[index] = options[i].option ?? '';
//                                 controller.checkBoxOptions.refresh();
//                                 print("checkbox value ${controller.msgBodyList[index].data?[index].data_text?.options?[i].option}");
//
//                                 // print("checkbox value ${controller.checkBoxOptions[i]}");
//                                 // print("checkbox value ${controller.msgBodyList[index].data_text?.options?[i].option}");
//                               },
//                               /*          onChanged: (value) {
//                             controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect = !(controller.msgBodyList[index].data_text?.options?[i].isSelect ?? false);
//
//                             // Store the selected option and its index in the selectedValues list
//                             if (value == true) {
//                               // Add to list if it's selected
//                               selectedValues.add({
//                                 'index': i,
//                                 'value': options[i].option ?? '',
//                               });
//                             } else {
//                               // Remove from list if it's deselected
//                               selectedValues.removeWhere((item) => item['index'] == i && item['value'] == options[i].option);
//                             }
//
//                             controller.checkBoxOptions.refresh();
//                             print("Selected Values: $selectedValues"); // Debugging line
//                           },*/
//                               /*          onChanged: (value) {
//                             // Toggle the checkbox value
//                             controller.msgBodyList[index].data_text?.options?[i].isSelect = value ?? false;
//
//                             // Check if the checkbox is selected or deselected
//                             if (value == true) {
//                               // Add to selectedCheckboxes if the checkbox is selected
//                               selectedCheckboxes.add({
//                                 'msg_body_index': index, // Store the message body index
//                                 'option_index': i, // Store the option index
//                                 'option_value': options[i].option, // Store the option value
//                               });
//                             } else {
//                               // Remove from selectedCheckboxes if the checkbox is deselected
//                               selectedCheckboxes.removeWhere((item) => item['msg_body_index'] == index && item['option_index'] == i && item['option_value'] == options[i].option);
//                             }
//
//                             controller.checkBoxOptions.refresh(); // Refresh if using reactive state
//                             print("Selected Checkboxes: $selectedCheckboxes"); // Debugging output
//                           },*/
//                               activeColor: AppColors.Purple,
//                             ),
//                           ),
//                         ],
//                       );
//                     }),
//                   )),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // for link
//   Widget buildLinkItem(index) {
//     //var linkUrl = controller.linkList[index].data_text?.link ?? '';
//     var linkUrl = '';
//     return ListView.builder(
//       itemCount: controller.linkList.length,
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       itemBuilder: (context, index) {
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//           child: Container(
//             padding: const EdgeInsets.all(8.0),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   controller.msgBodyList[index].data?[index].data_text?.title ?? 'Link Title',
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     if (linkUrl.isNotEmpty) {
//                       launchLinkURL(linkUrl); // Open link when clicked
//                     }
//                   },
//                   child: Text(
//                     linkUrl,
//                     style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // To open the link in a browser
//   void launchLinkURL(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   // for title
//   Widget buildTitleItem(index) {
//     return Padding(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 18.0,
//         ),
//         child: Text(
//           controller.msgBodyList[index].data?[index].data_text?.title ?? 'Title',
//           style: AppFonts.IbmPlexSans.copyWith(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ));
//   }
//
//   // file input
//
//   Widget buildFileInput(int index) {
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 18),
//           child: Container(
//               padding: const EdgeInsets.all(8.0),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: Colors.grey),
//               ),
//               child: Obx(
//                 () => Column(
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           "File-Input",
//                           style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
//                         ),
//                         Padding(
//                             padding: const EdgeInsets.only(right: 18.0),
//                             child: controller.msgBodyList[index].data?[index].is_reply_required == 1
//                                 ? Text(
//                                     "*",
//                                     style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                                   )
//                                 : Container())
//                       ],
//                     ),
//
//                     // Add PDF/DOC Button
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Visibility(
//                             visible: controller.documents.isEmpty, // Hide when images are added
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Container(
//                                 decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), color: AppColors.red, borderRadius: BorderRadius.circular(10)),
//                                 child: GestureDetector(
//                                   onTap: () async {
//                                 //    await controller.pickFile(); // Use the pickImage method
//                                   },
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Row(
//                                       children: [
//                                         Padding(
//                                           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                                           child: Icon(
//                                             Icons.attach_file,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         Text(
//                                           'Add File',
//                                           style: AppFonts.PublicaSans.copyWith(color: Colors.white, fontSize: 14),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     if (controller.selectedFilePat.isNotEmpty)
//                       Padding(
//                         padding: const EdgeInsets.only(top: 8.0, left: 8.0),
//                         child: Column(
//                           children: [
//                             Text(
//                               controller.selectedFilePat.split('/').last, // Show only the file name
//                               style: AppFonts.PublicaSans.copyWith(
//                                 fontSize: 14,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             Container(
//                               height: 1,
//                               color: Colors.grey.shade200,
//                             )
//                           ],
//                         ),
//                       ),
//
//                     // Remove Last Document Button
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           Container(
//                             width: 130,
//                             decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), color: AppColors.red, borderRadius: BorderRadius.circular(10)),
//                             child: GestureDetector(
//                               onTap: controller.documents.isNotEmpty
//                                   ? () {
//                                       controller.removeDocument(0); // Call the method to remove the last document
//                                     }
//                                   : null,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Row(
//                                   children: [
//                                     Icon(
//                                       Icons.delete,
//                                       color: Colors.white,
//                                     ),
//                                     Text(
//                                       'Remove file',
//                                       style: AppFonts.PublicaSans.copyWith(color: Colors.white, fontSize: 14),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               )),
//         );
//       },
//     );
//   }
//
//   // camera input
//   Widget buildCameraInput(int index) {
//     return ListView.builder(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
//           child: Container(
//             padding: const EdgeInsets.all(8.0),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: Colors.grey),
//             ),
//             child: Obx(
//               () => Column(
//                 children: [
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Left-hand side for the images and documents
//                       Expanded(
//                         child: Column(
//                           children: [
//                             // Display selected images
//                             ...controller.images.map((imagePath) {
//                               if (imagePath.isNotEmpty) {
//                                 return Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Image.file(
//                                     File(imagePath as String),
//                                     width: 130,
//                                     height: 130,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 );
//                               } else {
//                                 return SizedBox(); // Handle empty paths appropriately
//                               }
//                             }).toList(),
//                           ],
//                         ),
//                       ),
//
//                       // Right-hand side for the buttons
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(right: 10, top: 7),
//                             child: Row(
//                               children: [
//                                 Text(
//                                   "Camera- Input",
//                                   style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
//                                 ),
//                                 controller.msgBodyList[index].data?[index].is_reply_required == 1
//                                     ? Text(
//                                         "*",
//                                         style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                                       )
//                                     : Container()
//                               ],
//                             ),
//                           ),
//                           // Add Image Button - Only visible if there are no images
//                           Visibility(
//                             visible: controller.images.isEmpty, // Hide when images are added
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   border: Border.all(color: Colors.grey),
//                                   color: AppColors.red, // Replace AppColors.red if needed
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: GestureDetector(
//                                   onTap: () async {
//                                  //   await controller.pickImage(Get.context!); // Show the bottom sheet
//                                   },
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Row(
//                                       children: [
//                                         Padding(
//                                           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                                           child: Icon(
//                                             Icons.camera_alt_outlined,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         Text(
//                                           'Add Image',
//                                           style: TextStyle(color: Colors.white, fontSize: 14),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           // Remove Last Image Button
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.grey),
//                                 color: AppColors.red, // Replace AppColors.red if needed
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: GestureDetector(
//                                 onTap: controller.images.isNotEmpty
//                                     ? () {
//                                     //    controller.removeImage(controller.images.length - 1); // Remove the last image
//                                         print("removinf image${controller.removeImage}");
//                                       }
//                                     : null,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         Icons.camera_enhance,
//                                         color: Colors.white,
//                                       ),
//                                       Text(
//                                         'Remove Last Image',
//                                         style: TextStyle(color: Colors.white, fontSize: 14),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // for text-area input
//
//   Widget buildTextAreaInput(int index) {
//     // You can access the controller or state here if needed
//     final item = controller.msgBodyList[index].data?[index].data_text;
//
//     return ListView.builder(
//       itemCount: controller.textAreaList.length,
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Text(
//                     item?.title ?? 'Title', // Use the title from your item
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   controller.msgBodyList[index].data?[index].is_reply_required == 1
//                       ? Text(
//                           "*",
//                           style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                         )
//                       : Container()
//                 ],
//               ),
//               SizedBox(height: 8),
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: TextField(
//                   controller: controller.textAreaController,
//                   maxLines: 5, // Allows for multiple lines
//                   decoration: InputDecoration(
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.all(8),
//                     hintText: 'Type your details here...',
//                   ),
//                   onChanged: (value) {
//                     // Handle the input change if needed
//                     item?.text = value; // Assuming data_text stores the input
//                     print("text area input value ${value}");
//                     // value m aara h data value se data se kar jynge
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   // for video
//   Widget buildVideoItem(index) {
//     return FutureBuilder<String?>(
//       future: _generateThumbnail(controller.msgBodyList[index].data?[index].data_text?.link),
//       builder: (context, snapshot) {
//         // if (snapshot.connectionState == ConnectionState.waiting) {
//         //   return CircularProgressIndicator(); // Show loading spinner
//         // } else
//         if (snapshot.hasError || snapshot.data == null) {
//           return Icon(Icons.broken_image, size: 100); // Handle error case
//         } else {
//           return Padding(
//             padding: const EdgeInsets.all(18.0),
//             child: Container(
//               padding: const EdgeInsets.all(8.0),
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.file(
//                         File(snapshot.data!),
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       )),
//                   SizedBox(height: 8),
//                   Text(controller.msgBodyList[index].data?[index].data_text?.title ?? 'Video Title'),
//                   TextButton(
//                     onPressed: () {
//                       // Handle video play action
//                     },
//                     child: Text('Play Video'),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }
//       },
//     );
//   }
//
//   Future<String?> _generateThumbnail(String? videoUrl) async {
//     if (videoUrl == null) return null;
//
//     final tempDir = await getTemporaryDirectory();
//     final thumbnailPath = await VideoThumbnail.thumbnailFile(
//       video: videoUrl,
//       thumbnailPath: tempDir.path,
//       imageFormat: ImageFormat.JPEG,
//       maxHeight: 100, // Max height for the thumbnail
//       quality: 75,
//     );
//     return thumbnailPath;
//   }
//
//   // html content
//   Widget buildHtmlTextItem(index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Html(
//             data: controller.msgBodyList[index].data?[index].data_text?.title ?? '',
//           ),
//           SizedBox(height: 8),
//           Html(
//             data: controller.msgBodyList[index].data?[index].data_text?.text ?? '',
//             style: {
//               "body": Style(
//                 fontSize: FontSize(20),
//                 fontWeight: FontWeight.w800,
//                 color: Colors.black, // Grey color for the content
//               ),
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /*
// import 'dart:io';
//
// import 'package:e_messenger/app/modules/detail_screen/detail_screen_controller.dart';
// import 'package:e_messenger/app/modules/image_preview_screen/image_preview_screen.dart';
// import 'package:e_messenger/app/utils/app_colors.dart';
// import 'package:e_messenger/app/utils/app_fonts.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:get/get.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
//
// class DetailScreenPage extends StatelessWidget {
//   DetailScreenPage({Key? key}) : super(key: key);
//
//   DetailScreenController controller = Get.put(DetailScreenController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         leading: IconButton(
//             onPressed: Get.back,
//             icon: const Icon(
//               Icons.arrow_back_ios_new,
//               size: 18,
//             )),
//         title: //Text('Details'),
//             Text('${controller.scholorNo} - ${controller.studentName}', style: AppFonts.IbmPlexSans.copyWith(fontSize: 19, fontWeight: FontWeight.w600, color: AppColors.DarkGrey)),
//         centerTitle: false,
//       ),
//       body: SingleChildScrollView(
//         child: Obx(
//           () => Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Padding(
//                   padding: const EdgeInsets.only(left: 18.0, top: 10, right: 18),
//                   child: Text(
//                     controller.msgItem?.msg_detail?.subject_text ?? "",
//                     style: AppFonts.IbmPlexSans.copyWith(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.Blue,
//                     ),
//                   )),
//               SizedBox(height: 5),
//               Padding(
//                   padding: const EdgeInsets.only(left: 18.0, bottom: 5, right: 18),
//                   child: Text(
//                     'Show Up to: ${controller.formatDate(controller.msgItem?.msg_detail?.show_upto ?? "")}',
//                     //'Show upto',
//                     style: AppFonts.PublicaSans.copyWith(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w300,
//                       color: AppColors.grey,
//                     ),
//                   )),
//               Flexible(
//                   // height: 1500,
//                   child: controller.showLoader.value
//                       ? Center(
//                           child: CircularProgressIndicator(
//                           color: Colors.pink,
//                           backgroundColor: Colors.white,
//                         ))
//                       : controller.msgBodyList != null || controller.msgBodyList.isNotEmpty
//                           ? ListView.builder(
//                               physics: const NeverScrollableScrollPhysics(),
//                               itemCount: controller.msgBodyList.value.length,
//                               shrinkWrap: true,
//                               itemBuilder: (context, index) {
//                                 final item = controller.msgBodyList[index];
//                                 print("item::: ${item.msg_type}");
//                                 print("option:::::::: ${controller.msgBodyList[index].data}");
//                                 if (item.msg_type == 'IMAGE-DISPLAY' || item.msg_type == 'IMAGE-GROUPCHAT' || item.msg_type == 'IMAGE-INDIVIDUALCHAT' || item.msg_type == 'IMAGE-INPUT') {
//                                   return buildImageItem(index);
//                                 } else if (item.msg_type == 'YOUTUBE-DISPLAY' || item.msg_type == 'YOUTUBE-INPUT' || item.msg_type == 'YOUTUBE-GROUPCHAT' || item.msg_type == 'YOUTUBE-INDIVIDUALCHAT') {
//                                   return buildYoutubeItem(index);
//                                 } else if (item.msg_type == 'TEXTAREA-INPUT' || item.msg_type == 'TEXTAREA-DISPLAY' || item.msg_type == 'TEXTAREA-GROUPCHAT' || item.msg_type == 'TEXTAREA-INDIVIDUALCHAT') {
//                                   return buildTextAreaInput(index);
//                                 } else if (item.msg_type == 'TEXTBOX-INPUT' || item.msg_type == 'TEXTBOX-INDIVIDUALCHAT' || item.msg_type == 'TEXTBOX-GROUPCHAT' || item.msg_type == 'TEXTBOX-DISPLAY') {
//                                   return buildTextbox(index);
//                                 } else if (item.msg_type == 'OPTION-INPUT' || item.msg_type == 'OPTION-INDIVIDUALCHAT' || item.msg_type == 'OPTION-GROUPCHAT' || item.msg_type == 'OPTION-DISPLAY') {
//                                   return buildOptionInputItem(index);
//                                 } else if (item.msg_type == 'CHECKBOX-INPUT' || item.msg_type == 'CHECKBOX-DISPLAY' || item.msg_type == 'CHECKBOX-INDIVIDUALCHAT' || item.msg_type == 'CHECKBOX-GROUPCHAT') {
//                                   return buildCheckboxItem(index);
//                                 } else if (item.msg_type == 'VIDEO') {
//                                   return buildVideoItem(index);
//                                 } else if (item.msg_type == 'LINK-DISPLAY' || item.msg_type == 'LINK-GROUPCHAT' || item.msg_type == 'LINK-INDIVIDUALCHAT' || item.msg_type == 'LINK-INPUT') {
//                                   return buildLinkItem(index);
//                                 } else if (item.msg_type == 'TITLE-DISPLAY' || item.msg_type == 'TITLE-GROUPCHAT' || item.msg_type == 'TITLE-INDIVIDUALCHAT' || item.msg_type == 'TITLE-INPUT') {
//                                   return buildTitleItem(index);
//                                 } else if (item.msg_type == 'TEXT-DISPLAY' || item.msg_type == 'TEXT-GROUPCHAT' || item.msg_type == 'TEXT-INDIVIDUALCHAT' || item.msg_type == 'TEXT-INPUT') {
//                                   return buildHtmlTextItem(index); // New function for HTML content
//                                 } else if (item.msg_type == 'FILE-INPUT' || item.msg_type == 'FILE-GROUPCHAT' || item.msg_type == 'FILE-INDIVIDUALCHAT' || item.msg_type == 'FILE-DISPLAY') {
//                                   return buildFileInput(index); // New widget for file input
//                                 } else if (item.msg_type == 'CAMERA-INPUT' || item.msg_type == 'CAMERA-GROUPCHAT' || item.msg_type == 'CAMERA-INDIVIDUALCHAT' || item.msg_type == 'CAMERA-DISPLAY') {
//                                   return buildCameraInput(index); // New widget for camera input
//                                 } else {
//                                   return Container();
//                                 }
//                               },
//                             )
//                           : Center(child: Text("No data"))),
//               controller.msgItem?.msg_detail?.is_reply_required_any == 1
//                   ? Container(
//                       child: Padding(
//                         padding: const EdgeInsets.only(bottom: 40.0),
//                         child: GetBuilder<DetailScreenController>(
//                           builder: (controller) {
//                             return Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: ElevatedButton(
//                                 onPressed: () {
//                                   if (controller.isReply == 0) {
//                                     controller.sendReply();
//                                   }
//                                   // Handle Send Reply action
//                                 },
//                                 child: Text(
//                                   'Send Reply',
//                                   style: AppFonts.IbmPlexSans.copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
//                                 ),
//                                 style: ElevatedButton.styleFrom(backgroundColor: controller.isReply == 0 ? AppColors.red : Colors.grey),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     )
//                   : Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Container(
//                         height: 1,
//                       )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
// // for image
//   Widget buildImageItem(int index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Text(
//                 controller.msgBodyList[index].data?[index].data_text?.title ?? 'Title',
//                 style: AppFonts.IbmPlexSans.copyWith(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 Get.context!,
//                 MaterialPageRoute(
//                   builder: (context) => ImagePreviewScreen(imageUrl: controller.msgBodyList[index].data?[index].data_text!.link ?? ""),
//                 ),
//               );
//             },
//             child: Container(
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey)),
//               height: 180,
//               child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     controller.msgBodyList[index].data?[index].data_text!.link ?? "",
//                     width: double.infinity,
//                     fit: BoxFit.contain,
//                   )),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// // // for youtube
//   Widget buildYoutubeItem(index) {
//     var videoUrl = controller.msgBodyList[index].data?[index].data_text?.link;
//     print("::: ${videoUrl}");
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
//       child: Container(
//         padding: const EdgeInsets.all(6),
//         decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             GestureDetector(
//               onTap: () {
//                 if (videoUrl != null && videoUrl.isNotEmpty) {
//                   launchURL(videoUrl); // Open YouTube link when tapped
//                 }
//               },
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(15),
//                 child: Container(
//                   child: Image.network(
//                     'https://img.youtube.com/vi/${extractVideoId(videoUrl ?? "")}/hqdefault.jpg',
//                     height: 180,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       print("rrrrrr ${error}");
//                       return Container(
//                         color: Colors.black,
//                         child: Center(
//                           child: Image.network(
//                             "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAUlFOxGAxkxairx9qfOn5FrGdudFXFt8UIw&s",
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 8.0),
//               child: Text(
//                 controller.msgBodyList[index].data?[index].data_text?.title ?? 'YouTube Video',
//                 style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.bold, fontSize: 13),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: GestureDetector(
//                 onTap: () {
//                   if (videoUrl != null && videoUrl.isNotEmpty) {
//                     launchURL(videoUrl); // Open YouTube link when tapped
//                   }
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey.shade300),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(
//                           "assets/images/youtube.png",
//                           height: 30,
//                         ),
//                         SizedBox(width: 5),
//                         Text(
//                           "View YouTube",
//                           style: AppFonts.IbmPlexSans.copyWith(fontSize: 13, color: AppColors.grey),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// // Extract video ID from YouTube URL
//
//   String? extractVideoId(String url) {
//     final Uri uri = Uri.parse(url);
//     if (uri.host.contains('youtube.com')) {
//       return uri.queryParameters['v'] ?? '';
//     } else if (uri.host.contains('youtu.be')) {
//       return uri.pathSegments.last;
//     }
//     return '';
//   }
//
// // To open the YouTube link in a browser
//   void launchURL(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   // for text box
//   Widget buildTextbox(index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//       child: Column(
//         children: [
//           // Input 1
//           Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Text(
//                 " ${controller.msgBodyList[index].data?[index].data_text!.title}",
//                 style: AppFonts.IbmPlexSans.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
//               ),
//               controller.msgBodyList[index].data?[index].is_reply_required == 1
//                   ? Text(
//                       "*",
//                       style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                     )
//                   : Container()
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             child: TextField(
//               controller: controller.inputOneController,
//               decoration: InputDecoration(
//                   hintText: controller.msgBodyList[index].data?[index].data_text?.placeholder,
//                   filled: true,
//                   fillColor: Colors.white, // Background color of the TextField
//                   contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12), // Rounded corners
//                     borderSide: BorderSide.none, // Remove border lines
//                   ),
//                   enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300))),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   //  option- input can select one
//   Widget buildOptionInputItem(int index) {
//     final options = controller.msgBodyList[index].data?[index].data_text?.options ?? [];
//     controller.selectedIndex = 0.obs; // Track the selected index
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(controller.msgBodyList[index].data?[index].data_text?.title ?? "", style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600)),
//               controller.msgBodyList[index].data?[index].is_reply_required == 1
//                   ? Text(
//                       "*",
//                       style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                     )
//                   : Container()
//             ],
//           ),
//           const SizedBox(height: 10),
//           Obx(() => Column(
//                 children: List.generate(options.length, (i) {
//                   return GestureDetector(
//                     onTap: () {
//                       controller.selectedIndex.value = i; // Update the selected index
//                       print("button value ${controller.selectedIndex}");
//
//                       controller.selectOptions[index] = options[i].option ?? ''; // Store the selected option value
//                       print("Selected option for index $index: ${controller.selectOptions[index]}");
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         children: [
//                           Container(
//                             margin: const EdgeInsets.only(right: 8.0),
//                             height: 12, // Height of the small container
//                             width: 12, // Width of the small container
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: controller.selectedIndex.value == i ? Colors.green : Colors.transparent,
//                               border: Border.all(color: Colors.green),
//                             ),
//                           ),
//                           Expanded(
//                             child: Text(
//                               options[i].option ?? '',
//                               style: AppFonts.PublicaSans.copyWith(
//                                 fontSize: 15,
//                                 color: controller.selectedIndex.value == i ? AppColors.Blue : AppColors.grey,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 }),
//               )),
//         ],
//       ),
//     );
//   }
//
//   List<Map<String, dynamic>> selectedValues = [];
//   List<Map<String, dynamic>> selectedCheckboxes = [];
//   // for check box can selct multiple option
//   Widget buildCheckboxItem(int index) {
//     final options = controller.msgBodyList[index].data?[index].data_text?.options ?? [];
//     controller.checkBoxOptions = List<bool>.filled(options.length, false).obs;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(controller.msgBodyList[index].data?[index].data_text?.title ?? "", style: AppFonts.IbmPlexSans.copyWith(fontWeight: FontWeight.w600)),
//               controller.msgBodyList[index].data?[index].is_reply_required == 1
//                   ? Text(
//                       "*",
//                       style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                     )
//                   : Container()
//             ],
//           ),
//           const SizedBox(height: 10),
//           Obx(() => Column(
//                 children: List.generate(options.length, (i) {
//                   return Row(
//                     children: [
//                       Expanded(
//                         child: CheckboxListTile(
//                           value: controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect,
//                           title: Text(
//                             options[i].option ?? '',
//                             style: AppFonts.PublicaSans.copyWith(
//                               fontSize: 15,
//                               color: controller.checkBoxOptions[i] ? AppColors.Blue : AppColors.grey,
//                             ),
//                           ),
//                           onChanged: (value) {
//                             controller.checkBoxOptions[index] = value ?? false;
//                             //controller.checkBoxOptions[i] = value ?? false;
//                             controller.checkBoxOptions.refresh();
//
//                             controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect = !(controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect ?? false);
//                             // controller.checkBoxOptions[i] = !controller.checkBoxOptions[i];
//                             // controller.selectOptions[index] = options[i].option ?? '';
//                             controller.checkBoxOptions.refresh();
//                             print("checkbox value ${controller.msgBodyList[index].data?[index].data_text?.options?[i].option}");
//
//                             // print("checkbox value ${controller.checkBoxOptions[i]}");
//                             // print("checkbox value ${controller.msgBodyList[index].data_text?.options?[i].option}");
//                           },
//                           /*          onChanged: (value) {
//                             controller.msgBodyList[index].data?[index].data_text?.options?[i].isSelect = !(controller.msgBodyList[index].data_text?.options?[i].isSelect ?? false);
//
//                             // Store the selected option and its index in the selectedValues list
//                             if (value == true) {
//                               // Add to list if it's selected
//                               selectedValues.add({
//                                 'index': i,
//                                 'value': options[i].option ?? '',
//                               });
//                             } else {
//                               // Remove from list if it's deselected
//                               selectedValues.removeWhere((item) => item['index'] == i && item['value'] == options[i].option);
//                             }
//
//                             controller.checkBoxOptions.refresh();
//                             print("Selected Values: $selectedValues"); // Debugging line
//                           },*/
//                           /*          onChanged: (value) {
//                             // Toggle the checkbox value
//                             controller.msgBodyList[index].data_text?.options?[i].isSelect = value ?? false;
//
//                             // Check if the checkbox is selected or deselected
//                             if (value == true) {
//                               // Add to selectedCheckboxes if the checkbox is selected
//                               selectedCheckboxes.add({
//                                 'msg_body_index': index, // Store the message body index
//                                 'option_index': i, // Store the option index
//                                 'option_value': options[i].option, // Store the option value
//                               });
//                             } else {
//                               // Remove from selectedCheckboxes if the checkbox is deselected
//                               selectedCheckboxes.removeWhere((item) => item['msg_body_index'] == index && item['option_index'] == i && item['option_value'] == options[i].option);
//                             }
//
//                             controller.checkBoxOptions.refresh(); // Refresh if using reactive state
//                             print("Selected Checkboxes: $selectedCheckboxes"); // Debugging output
//                           },*/
//                           activeColor: AppColors.Purple,
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//               )),
//         ],
//       ),
//     );
//   }
//
//   // for link
//   Widget buildLinkItem(index) {
//     var linkUrl = controller.msgBodyList[index].data?[index].data_text?.link ?? '';
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 5),
//       child: Container(
//         padding: const EdgeInsets.all(8.0),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               controller.msgBodyList[index].data?[index].data_text?.title ?? 'Link Title',
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             GestureDetector(
//               onTap: () {
//                 if (linkUrl.isNotEmpty) {
//                   launchLinkURL(linkUrl); // Open link when clicked
//                 }
//               },
//               child: Text(
//                 linkUrl,
//                 style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // To open the link in a browser
//   void launchLinkURL(String url) async {
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
//
//   // for title
//   Widget buildTitleItem(index) {
//     return Padding(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 18.0,
//         ),
//         child: Text(
//           controller.msgBodyList[index].data?[index].data_text?.title ?? 'Title',
//           style: AppFonts.IbmPlexSans.copyWith(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ));
//   }
//
//   // html content
//   Widget buildHtmlTextItem(index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Html(
//             data: controller.msgBodyList[index].data?[index].data_text?.title ?? '',
//           ),
//           SizedBox(height: 8),
//           Html(
//             data: controller.msgBodyList[index].data?[index].data_text?.text ?? '',
//             style: {
//               "body": Style(
//                 fontSize: FontSize(20),
//                 fontWeight: FontWeight.w800,
//                 color: Colors.black, // Grey color for the content
//               ),
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   // file input
//
//   Widget buildFileInput(int index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 18),
//       child: Container(
//           padding: const EdgeInsets.all(8.0),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: Colors.grey),
//           ),
//           child: Obx(
//             () => Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Text(
//                       "File-Input",
//                       style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
//                     ),
//                     Padding(
//                         padding: const EdgeInsets.only(right: 18.0),
//                         child: controller.msgBodyList[index].data?[index].is_reply_required == 1
//                             ? Text(
//                                 "*",
//                                 style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                               )
//                             : Container())
//                   ],
//                 ),
//
//                 // Add PDF/DOC Button
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Visibility(
//                         visible: controller.documents.isEmpty, // Hide when images are added
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Container(
//                             decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), color: AppColors.red, borderRadius: BorderRadius.circular(10)),
//                             child: GestureDetector(
//                               onTap: () async {
//                                 await controller.pickFile(); // Use the pickImage method
//                               },
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Row(
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                                       child: Icon(
//                                         Icons.attach_file,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     Text(
//                                       'Add File',
//                                       style: AppFonts.PublicaSans.copyWith(color: Colors.white, fontSize: 14),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 if (controller.selectedFilePath.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8.0, left: 8.0),
//                     child: Column(
//                       children: [
//                         Text(
//                           controller.selectedFilePath.split('/').last, // Show only the file name
//                           style: AppFonts.PublicaSans.copyWith(
//                             fontSize: 14,
//                             color: Colors.black,
//                           ),
//                         ),
//                         Container(
//                           height: 1,
//                           color: Colors.grey.shade200,
//                         )
//                       ],
//                     ),
//                   ),
//
//                 // Remove Last Document Button
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Container(
//                         width: 130,
//                         decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), color: AppColors.red, borderRadius: BorderRadius.circular(10)),
//                         child: GestureDetector(
//                           onTap: controller.documents.isNotEmpty
//                               ? () {
//                                   controller.removeDocument(0); // Call the method to remove the last document
//                                 }
//                               : null,
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   Icons.delete,
//                                   color: Colors.white,
//                                 ),
//                                 Text(
//                                   'Remove file',
//                                   style: AppFonts.PublicaSans.copyWith(color: Colors.white, fontSize: 14),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           )),
//     );
//   }
//
//   // camera input
//   Widget buildCameraInput(int index) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
//       child: Container(
//         padding: const EdgeInsets.all(8.0),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: Colors.grey),
//         ),
//         child: Obx(
//           () => Column(
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Left-hand side for the images and documents
//                   Expanded(
//                     child: Column(
//                       children: [
//                         // Display selected images
//                         ...controller.images.map((imagePath) {
//                           if (imagePath.isNotEmpty) {
//                             return Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.file(
//                                 File(imagePath),
//                                 width: 130,
//                                 height: 130,
//                                 fit: BoxFit.cover,
//                               ),
//                             );
//                           } else {
//                             return SizedBox(); // Handle empty paths appropriately
//                           }
//                         }).toList(),
//                       ],
//                     ),
//                   ),
//
//                   // Right-hand side for the buttons
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(right: 10, top: 7),
//                         child: Row(
//                           children: [
//                             Text(
//                               "Camera- Input",
//                               style: AppFonts.IbmPlexSans.copyWith(fontSize: 22),
//                             ),
//                             controller.msgBodyList[index].data?[index].is_reply_required == 1
//                                 ? Text(
//                                     "*",
//                                     style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                                   )
//                                 : Container()
//                           ],
//                         ),
//                       ),
//                       // Add Image Button - Only visible if there are no images
//                       Visibility(
//                         visible: controller.images.isEmpty, // Hide when images are added
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.grey),
//                               color: AppColors.red, // Replace AppColors.red if needed
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: GestureDetector(
//                               onTap: () async {
//                                 await controller.pickImage(Get.context!); // Show the bottom sheet
//                               },
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: Row(
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                                       child: Icon(
//                                         Icons.camera_alt_outlined,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     Text(
//                                       'Add Image',
//                                       style: TextStyle(color: Colors.white, fontSize: 14),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       // Remove Last Image Button
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             border: Border.all(color: Colors.grey),
//                             color: AppColors.red, // Replace AppColors.red if needed
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: GestureDetector(
//                             onTap: controller.images.isNotEmpty
//                                 ? () {
//                                     controller.removeImage(controller.images.length - 1); // Remove the last image
//                                     print("removinf image${controller.removeImage}");
//                                   }
//                                 : null,
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.camera_enhance,
//                                     color: Colors.white,
//                                   ),
//                                   Text(
//                                     'Remove Last Image',
//                                     style: TextStyle(color: Colors.white, fontSize: 14),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // for video
//   Widget buildVideoItem(index) {
//     return FutureBuilder<String?>(
//       future: _generateThumbnail(controller.msgBodyList[index].data?[index].data_text?.link),
//       builder: (context, snapshot) {
//         // if (snapshot.connectionState == ConnectionState.waiting) {
//         //   return CircularProgressIndicator(); // Show loading spinner
//         // } else
//         if (snapshot.hasError || snapshot.data == null) {
//           return Icon(Icons.broken_image, size: 100); // Handle error case
//         } else {
//           return Padding(
//             padding: const EdgeInsets.all(18.0),
//             child: Container(
//               padding: const EdgeInsets.all(8.0),
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey)),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.file(
//                         File(snapshot.data!),
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                       )),
//                   SizedBox(height: 8),
//                   Text(controller.msgBodyList[index].data?[index].data_text?.title ?? 'Video Title'),
//                   TextButton(
//                     onPressed: () {
//                       // Handle video play action
//                     },
//                     child: Text('Play Video'),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }
//       },
//     );
//   }
//
//   Future<String?> _generateThumbnail(String? videoUrl) async {
//     if (videoUrl == null) return null;
//
//     final tempDir = await getTemporaryDirectory();
//     final thumbnailPath = await VideoThumbnail.thumbnailFile(
//       video: videoUrl,
//       thumbnailPath: tempDir.path,
//       imageFormat: ImageFormat.JPEG,
//       maxHeight: 100, // Max height for the thumbnail
//       quality: 75,
//     );
//     return thumbnailPath;
//   }
//
//   // for text-area input
//
//   Widget buildTextAreaInput(int index) {
//     // You can access the controller or state here if needed
//     final item = controller.msgBodyList[index].data?[index].data_text;
//
//     return ListView.builder(
//       itemCount: controller.textAreaList.length,
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemBuilder: (context, j) {
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Text(
//                     item?.title ?? 'Title', // Use the title from your item
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   controller.msgBodyList[index].data?[index].is_reply_required == 1
//                       ? Text(
//                           "*",
//                           style: AppFonts.IbmPlexSans.copyWith(color: AppColors.red),
//                         )
//                       : Container()
//                 ],
//               ),
//               SizedBox(height: 8),
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: TextField(
//                   controller: controller.textAreaController,
//                   maxLines: 5, // Allows for multiple lines
//                   decoration: InputDecoration(
//                     border: InputBorder.none,
//                     contentPadding: EdgeInsets.all(8),
//                     hintText: 'Type your details here...',
//                   ),
//                   onChanged: (value) {
//                     // Handle the input change if needed
//                     item?.text = value; // Assuming data_text stores the input
//                     print("text area input value ${value}");
//                     // value m aara h data value se data se kar jynge
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }*/
