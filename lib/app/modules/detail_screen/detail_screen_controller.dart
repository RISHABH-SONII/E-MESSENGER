/*import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/open_msg_response/open_msg_response.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DetailScreenController extends GetxController {
  // Observable variable to store some data (if required)
  var _obj = ''.obs;
  var showLoader = true.obs;
  set obj(value) => _obj.value = value;
  get obj => _obj.value;
  RxList<MsgBody> msgsBody = <MsgBody>[].obs;
  String? msgId = '';

  OpenMsgData? msgBodyDetails;
  // List of YouTube video URLs
  final List<String> videoUrls = [
    'https://youtu.be/VTLCoHnyACE?si=ZL4SC19WEdfMjIvU',
    'https://youtu.be/Dxu7GKtdbnA?si=GfZ_RVi3H9kiCdCE',
    'https://youtu.be/qR9U6bKxJ7g?si=H7O8lE_TBhAVpbxx',
  ];

  // List to store YoutubePlayerControllers
  late List<YoutubePlayerController> youtubePlayerControllerList;

  @override
  void onInit() {
    super.onInit();
    msgId = Get.arguments['sended_msg_id'];
    // Initialize the YoutubePlayerControllers based on the video URLs
    youtubePlayerControllerList = videoUrls.map((videoUrl) {
      String? videoId = YoutubePlayer.convertUrlToId(videoUrl);
      return YoutubePlayerController(
        initialVideoId: videoId ?? '', // Handle potential null values
        flags: const YoutubePlayerFlags(
          autoPlay: false, // Set to true if you want videos to autoplay
          mute: false, // Set to true if you want videos to be muted by default
        ),
      );
    }).toList();
    getOpenSingleMsg(msgId!);
  }

  @override
  void onClose() {
    // Dispose of the controllers when they are no longer needed
    for (var controller in youtubePlayerControllerList) {
      controller.dispose();
    }
    super.onClose();
  }

  // Method to launch YouTube URL using the url_launcher package
  Future<void> launchYoutubeUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void getOpenSingleMsg(String msgId) async {
    var loginToken = await SecureStorage().readSecureData("token");
    var client = ApiClient();
    await client.openMsgApi(msgId, "Bearer $loginToken").then((value) {
      showLoader.value = false;
      if (value.status == true) {
        msgBodyDetails = value.data;
        print("feeDATA${msgBodyDetails}");
        update();
      } else {
        print("else state");
      }
    }).onError((error, stackTrace) {
      showLoader.value = false;
      print("Error: $error");
    });
  }
}*/

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/add_image_response/add_image_response.dart';
import 'package:e_messenger/app/response_model/open_msg_response/open_msg_response.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:e_messenger/secure_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailScreenController extends GetxController {
  List<TextEditingController> inputControllers = [];

  OpenMsgData? msgItem;
  Rx<DataText>? dataText;
  RxList<MsgBody> msgBodyList = <MsgBody>[].obs;
  RxList<TypeDataList> imageList = <TypeDataList>[].obs;
  RxList<TypeDataList> textList = <TypeDataList>[].obs;
  RxList<TypeDataList> titleList = <TypeDataList>[].obs;
  RxList<TypeDataList> youtubeList = <TypeDataList>[].obs;
  RxList<TypeDataList> textAreaList = <TypeDataList>[].obs;
  RxList<TypeDataList> fileInputList = <TypeDataList>[].obs;
  RxList<TypeDataList> cameraInputList = <TypeDataList>[].obs;
  RxList<TypeDataList> optionInputList = <TypeDataList>[].obs;
  RxList<TypeDataList> checkBoxList = <TypeDataList>[].obs;
  RxList<TypeDataList> textBoxList = <TypeDataList>[].obs;
  RxList<TypeDataList> linkList = <TypeDataList>[].obs;
  RxList<TypeDataList> dataList = <TypeDataList>[].obs;
  RxList<TypeDataList> allWidgetsList = <TypeDataList>[].obs;

  RxBool isFormReadOnly = false.obs;
  Map<String, dynamic> replyData = {};

  String? msgId = '';
  String? messageId = '';
  String? studentName = '';
  var showLoader = true.obs;
  var images = <List<String>>[].obs;

  var documents = <dynamic>[].obs;
  var selectedFilePat = ''.obs;
  var selectedFilePaths = <String>[].obs;

  var optionMsgId = 0;
  var textMsgId = 0;
  var fileMsgId = 0;
  var scholorNo = "";
  var ImageMsgId = 0;
  var bioMsgId = 0;
  var chekMsgId = 0;
  var studentNumber = 0;
  var studentMainId = 0;
  var studentID = 0;
  var fileUrl = "";
  var imageUrl = "";
  int isReply = 0; // 0 for not replied, 1 for replied
  var checkBoxOptions = [].obs;
  RxBool isSubmit = true.obs;
  final Map<int, String> selectOptions =
      {}; // Map to hold the selected option for each index
  @override
  Future<void> onInit() async {
    // TODO: implement onInit
    super.onInit();
    msgId = Get.arguments['msgId'];
    messageId = Get.arguments['sendedMsgId'];
    studentName = Get.arguments['stuName'];
    studentNumber = Get.arguments['studentNumber'];
    studentMainId = Get.arguments['studentMainId'];
    scholorNo = Get.arguments['scholorNo'];
    await detailMsg(msgId!, messageId!);
  }

  final picker = ImagePicker();

  Future<void> pickImage(BuildContext context, int index) async {
    final picker = ImagePicker();

    final pickedFile = await showModalBottomSheet<XFile>(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewPadding.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Take a photo'),
                onTap: () async {
                  Navigator.pop(context,
                      await picker.pickImage(source: ImageSource.camera));
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_album),
                title: Text('Choose from gallery'),
                onTap: () async {
                  Navigator.pop(context,
                      await picker.pickImage(source: ImageSource.gallery));
                },
              ),
            ],
          ),
        );
      },
    );

    // If a file is selected, handle it accordingly
    if (pickedFile != null) {
      print("Selected File Path: ${pickedFile.path}");

      // Ensure images list has enough elements
      if (images.length <= index) {
        images.add(
            []); // Add a new list if it doesn't exist for the current index
      }

      // Add the selected image path to the correct index
      images[index].add(pickedFile.path);

      await updateAddImage(index);

      // Update the UI (notify listeners for rebuild)
      update(); // This triggers a UI update if you're using GetX.
    }
  }

  Future<void> pickMultipleImages(int index) async {
    final picker = ImagePicker();

    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles != null && pickedFiles.isNotEmpty) {
      if (images.length <= index) {
        images.add([]);
      }

      for (var pickedFile in pickedFiles) {
        images[index].add(pickedFile.path);
      }

      updateAddImage(index);
      update();
    }
  }

  void removeImage(int index) {
    if (images[index].isNotEmpty) {
      images[index].removeLast(); // Remove the last image of the selected index
      
      // Also remove the corresponding URL if it exists
      if (imageUrls.length > index && imageUrls[index].isNotEmpty) {
        imageUrls[index].removeLast();
      }
      
      print("Image Removed :${images[index].length}");
      print("ImageUrls after removal: ${imageUrls.length > index ? imageUrls[index].length : 'N/A'}");
      update(); // Update the UI after removal
    }
  }

  var fileUrls = <String>[].obs;

  void removeDocument(int index) {
    if (index >= 0 && index < selectedFilePaths.length) {
      selectedFilePaths[index] = '';
      documents[index] = '';

      // Also clear the uploaded URL if exists
      if (index < fileUrls.length) {
        fileUrls[index] = '';
      }

      update();
    }
  }


  // void removeDocument(int index) {
  //   if (documents.isNotEmpty && index >= 0 && index < documents.length) {
  //     documents.removeAt(index);
  //     print("Document removed at index $index");
  //
  //     if (selectedFilePaths.length > index) {
  //       selectedFilePaths.removeAt(index);
  //       print("File path removed at index $index");
  //     }
  //
  //     update(); // Update the UI
  //   }
  // }

  // Future<void> pickFile(int index) async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(
  //     type: FileType.custom,
  //     allowedExtensions: ['pdf', 'doc', 'docx'],
  //   );
  //
  //   if (result != null && result.files.isNotEmpty) {
  //     if (selectedFilePaths.length <= index) {
  //       for (int i = selectedFilePaths.length; i <= index; i++) {
  //         selectedFilePaths.add(''); // Add empty string to fill the gap
  //       }
  //     }
  //
  //     if (documents.length <= index) {
  //       for (int i = documents.length; i <= index; i++) {
  //         documents.add(''); // Add empty string to fill the gap
  //       }
  //     }
  //
  //     // Set the new file path for the selected index
  //     selectedFilePaths[index] = result.files.single.path ?? '';
  //     documents[index] = result.files.single.path ?? ''; // Update the documents list
  //
  //     update(); // Update the UI
  //     updateAddPdfDoc(); // Call the API function
  //   }
  // }

  Future<void> pickFile(int index) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.isNotEmpty) {
      // Ensure lists are long enough
      while (selectedFilePaths.length <= index) {
        selectedFilePaths.add('');
      }
      while (documents.length <= index) {
        documents.add('');
      }
      while (fileUrls.length <= index) {
        fileUrls.add('');
      }

      // Set the new file path
      selectedFilePaths[index] = result.files.single.path ?? '';
      documents[index] = result.files.single.path ?? '';

      // Upload the file and get URL
      await updateAddPdfDoc(index);

      update();
    }
  }

  // void updateAddPdfDoc() async {
  //   final isConnected = await MyUtils.checkInternetConnectivity();
  //   if (!isConnected) return;
  //
  //   AddImageResponse? response;
  //   final client = ApiClient();
  //   var loginToken = await SecureStorage().readSecureData("token");
  //
  //   print(
  //       'Image added successfully ${documents}'); // Debugging: check the content of documents
  //
  //   try {
  //     if (documents.isNotEmpty && documents[0].isNotEmpty) {
  //       response = await client.addDoc$PdfApi(File(documents[0]));
  //     }
  //
  //     if (response != null && response.status == "success") {
  //       fileUrl = response.url.toString();
  //       print("File URL response=====> ${fileUrl}");
  //       print('Documents added successfully ${documents}');
  //     } else {
  //       print(
  //           "Failed to update profile. Response: ${response?.message ?? 'No response'}");
  //     }
  //   } catch (e) {
  //     print("Exception: $e");
  //   }
  // }

  Future<void> updateAddPdfDoc(int index) async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;

    try {
      if (documents[index].isNotEmpty) {
        final client = ApiClient();
        AddImageResponse? response =
            await client.uploadFileApi(File(documents[index]));

        if (response != null && response.status == "success") {
          // Store the URL for this specific file input
          if (fileUrls.length <= index) {
            for (int i = fileUrls.length; i <= index; i++) {
              fileUrls.add('');
            }
          }
          fileUrls[index] = response.url.toString();
          print("File URL for index $index: ${fileUrls[index]}");
        }
      }
    } catch (e) {
      print("Exception in updateAddPdfDoc: $e");
    }
  }

  var selectedIndex = (1).obs;

  void selectOption(int optionIndex) {
    selectedIndex.value = optionIndex;
  }

  Future<void> replyMsgApi(String msgId, String messageId) async {
    if (!await MyUtils.checkInternetConnectivity()) return;

    showLoader.value = true;
    print('ReplyMsgApi called with msgId: $msgId, messageId: $messageId');

    try {
      final loginToken = await SecureStorage().readSecureData("token");
      final response =
          await ApiClient().replyMsg(msgId, messageId, "Bearer $loginToken");

      if (response['status'] == true) {
        populateFormFromReply(response);
        print("Reply API Success: ${response}");

        update();
      } else {
        print('Reply API Status False: ${response['message']}');
      }
    } on DioException catch (dioError) {
      if (dioError.response?.statusCode == 404) {
        print('No reply found for these message IDs');
        isFormReadOnly.value = false;
        update();
      } else {
        _handleOtherErrors(dioError);
      }
    } catch (error) {
      print('General Error: $error');
      // Get.snackbar("Error", "Something went wrong", backgroundColor: Colors.red);
    } finally {
      showLoader.value = false;
      update();
    }
  }

  void _handleOtherErrors(DioException dioError) {
    String errorMessage = "Something went wrong";

    switch (dioError.response?.statusCode) {
      case 401:
        errorMessage = "Authentication failed. Please login again.";
        break;
      case 500:
        errorMessage = "Server error. Please try again later.";
        break;
      default:
        errorMessage = dioError.response?.data?['message'] ?? "Request failed";
    }

    // Get.snackbar("Error", errorMessage,
    //     backgroundColor: Colors.red, colorText: Colors.white);
  }

  void populateFormFromReply(Map<String, dynamic> apiResponse) {
    print('=== POPULATING FORM FROM REPLY ===');
    if (apiResponse['status'] == true && apiResponse['data'] != null) {
      final replyBodies = apiResponse['data']['replyBodies'] as List<dynamic>?;
      print('Reply bodies count: ${replyBodies?.length ?? 0}');

      if (replyBodies != null && replyBodies.isNotEmpty) {
        isFormReadOnly.value = true;
        replyData.clear(); // Clear previous data

        // Process each reply body
        for (var reply in replyBodies) {
          final msgBodyId = reply['msg_body_id'];
          final msgType = reply['msg_type'];
          final dataReplyText = reply['data_reply_text'];
          
          print('Processing reply: msg_body_id=$msgBodyId, msg_type=$msgType, data_reply_text=$dataReplyText');

          if (dataReplyText != null) {
            try {
              final replyJson = jsonDecode(dataReplyText);
              replyData[msgBodyId.toString()] = {
                'type': msgType,
                'data': replyJson
              };
              print('Stored reply data for msg_body_id $msgBodyId: type=$msgType, data=$replyJson');
            } catch (e) {
              print('Error parsing reply data: $e');
            }
          }
        }

        print('Total reply data stored: ${replyData.length}');
        print('Reply data keys: ${replyData.keys.toList()}');

        // Populate specific form types
        _populateOptionInputs();
        _populateCheckboxInputs();
        _populateTextInputs();
        _populateTextAreaInputs();
        _populateFileInputs();
        _populateCameraInputs();

        update(); // Trigger UI update
      } else {
        // No reply bodies found, form should be editable
        print('No reply bodies found');
        isFormReadOnly.value = false;
        update();
      }
    } else {
      // API response indicates no reply data
      print('API response status false or data null');
      isFormReadOnly.value = false;
      update();
    }
  }

  void _populateFileInputs() {
    for (int i = 0; i < fileInputList.length; i++) {
      final item = fileInputList[i];
      final msgBodyId = item.msg_body_id?.toString();

      if (msgBodyId != null && replyData.containsKey(msgBodyId)) {
        final reply = replyData[msgBodyId];
        if (reply['type']?.contains('FILE') == true && (reply['type']?.contains('INPUT') == true
            || reply['type']?.contains('DISPLAY') == true || reply['type']?.contains('INDIVIDUALCHAT') == true || reply['type']?.contains('GROUPCHAT') == true)) {
          final fileUrl = reply['data']['imageURIsave'] ?? '';
          if (fileUrl.isNotEmpty) {
            // Ensure fileUrls list is long enough
            while (fileUrls.length <= i) {
              fileUrls.add('');
            }
            fileUrls[i] = fileUrl;
          }
        }
      }
    }
  }

  void _populateCameraInputs() {
    print("=== POPULATING CAMERA INPUTS ===");
    print("cameraInputList length: ${cameraInputList.length}");
    print("Available reply data keys: ${replyData.keys.toList()}");
    
    // Find all CAMERA reply data
    final cameraReplies = replyData.values.where((reply) => 
        reply['type']?.contains('CAMERA') == true && 
        (reply['type']?.contains('INPUT') == true || reply['type']?.contains('DISPLAY') == true ||
         reply['type']?.contains('INDIVIDUALCHAT') == true || 
         reply['type']?.contains('GROUPCHAT') == true)).toList();
    
    print("Found ${cameraReplies.length} CAMERA replies");
    
    for (int i = 0; i < cameraInputList.length && i < cameraReplies.length; i++) {
      final item = cameraInputList[i];
      final reply = cameraReplies[i];
      print("CAMERA-INPUT $i: msg_body_id=${item.msg_body_id}");
      print("CAMERA-INPUT $i: Using reply data: $reply");
      
      final imageUrl = reply['data']['imageURIsave'] ?? '';
      print("CAMERA-INPUT $i: Setting image URL: '$imageUrl'");
      if (imageUrl.isNotEmpty) {
        // Ensure imageUrls list is long enough
        while (imageUrls.length <= i) {
          imageUrls.add([]);
        }
        imageUrls[i] = [imageUrl]; // Assuming single image for camera input
      }
    }
  }

  void _populateOptionInputs() {
    print("=== POPULATING OPTION INPUTS ===");
    print("optionInputList length: ${optionInputList.length}");
    print("Available reply data keys: ${replyData.keys.toList()}");
    
    // Find all OPTION reply data
    final optionReplies = replyData.values.where((reply) => 
        reply['type']?.contains('OPTION') == true && 
        (reply['type']?.contains('INPUT') == true || reply['type']?.contains('DISPLAY') == true ||
         reply['type']?.contains('INDIVIDUALCHAT') == true || 
         reply['type']?.contains('GROUPCHAT') == true)).toList();
    
    print("Found ${optionReplies.length} OPTION replies");
    
    for (int i = 0; i < optionInputList.length && i < optionReplies.length; i++) {
      final item = optionInputList[i];
      final reply = optionReplies[i];
      print("OPTION-INPUT $i: msg_body_id=${item.msg_body_id}");
      print("OPTION-INPUT $i: Using reply data: $reply");

      final replyDataJson = reply['data'];
      final selectedOptions = List<String>.from(replyDataJson['selected'] ?? []);
      print("OPTION-INPUT $i: Selected options: $selectedOptions");

      // Find and set the selected option
      final options = item.data_text?.options;
      if (options != null && selectedOptions.isNotEmpty) {
        // First, clear all selections
        for (var option in options) {
          option.isSelect = false;
        }

        // Then find and select the correct option (OPTION-INPUT should only have one selection)
        final selectedOption = selectedOptions.first;
        print("OPTION-INPUT $i: Looking for option: $selectedOption");

        for (int j = 0; j < options.length; j++) {
          print("OPTION-INPUT $i: Checking option $j: ${options[j].option}");
          if (options[j].option == selectedOption) {
            options[j].isSelect = true; // Mark the option as selected
            selectedIndexMap.putIfAbsent(i, () => j.obs);
            selectedIndexMap[i]?.value = j;
            selectOptions[i] = selectedOption;
            print("OPTION-INPUT $i: Selected option $j: ${options[j].option}");
            break;
          }
        }
      }
    }
    print("=== END POPULATING OPTION INPUTS ===");
  }

  void _populateCheckboxInputs() {
    print("=== POPULATING CHECKBOX INPUTS ===");
    print("checkBoxList length: ${checkBoxList.length}");
    print("Available reply data keys: ${replyData.keys.toList()}");
    
    // Find all CHECKBOX reply data
    final checkboxReplies = replyData.values.where((reply) => 
        reply['type']?.contains('CHECKBOX') == true && 
        (reply['type']?.contains('INPUT') == true || reply['type']?.contains('DISPLAY') == true ||
         reply['type']?.contains('INDIVIDUALCHAT') == true || 
         reply['type']?.contains('GROUPCHAT') == true)).toList();
    
    print("Found ${checkboxReplies.length} CHECKBOX replies");
    
    for (int i = 0; i < checkBoxList.length && i < checkboxReplies.length; i++) {
      final item = checkBoxList[i];
      final reply = checkboxReplies[i];
      print("CHECKBOX-INPUT $i: msg_body_id=${item.msg_body_id}");
      print("CHECKBOX-INPUT $i: Using reply data: $reply");

      final selectedOptions = List<String>.from(reply['data']['selected'] ?? []);
      print("CHECKBOX-INPUT $i: Selected options: $selectedOptions");

      // Set checkbox selections
      final options = item.data_text?.options;
      if (options != null) {
        for (var option in options) {
          final isSelected = selectedOptions.contains(option.option);
          option.isSelect = isSelected;
          print("CHECKBOX-INPUT $i: Option '${option.option}' isSelected: $isSelected");
        }
      }
    }
    print("=== END POPULATING CHECKBOX INPUTS ===");
  }

  void _populateTextInputs() {
    for (int i = 0; i < textBoxList.length; i++) {
      final item = textBoxList[i];
      final msgBodyId = item.msg_body_id?.toString();

      if (msgBodyId != null && replyData.containsKey(msgBodyId)) {
        final reply = replyData[msgBodyId];
        if (reply['type']?.contains('TEXTBOX') == true && (reply['type']?.contains('INPUT') ==
            true || reply['type']?.contains('DISPLAY') == true || reply['type']?.contains('INDIVIDUALCHAT') == true || reply['type']?.contains('GROUPCHAT') == true)) {
          final text = reply['data']['text'] ?? '';
          if (i < inputControllers.length) {
            inputControllers[i].text = text;
          }
        }
      }
    }
  }

  void _populateTextAreaInputs() {
    print("=== POPULATING TEXTAREA INPUTS ===");
    print("textAreaList length: ${textAreaList.length}");
    print("Available reply data keys: ${replyData.keys.toList()}");
    
    // Find all TEXTAREA reply data
    final textareaReplies = replyData.values.where((reply) => 
        reply['type']?.contains('TEXTAREA') == true && 
        (reply['type']?.contains('INPUT') == true || reply['type']?.contains('DISPLAY') == true ||
         reply['type']?.contains('INDIVIDUALCHAT') == true || 
         reply['type']?.contains('GROUPCHAT') == true)).toList();
    
    print("Found ${textareaReplies.length} TEXTAREA replies");
    
    for (int i = 0; i < textAreaList.length && i < textareaReplies.length; i++) {
      final item = textAreaList[i];
      final reply = textareaReplies[i];
      print("TEXTAREA-INPUT $i: msg_body_id=${item.msg_body_id}");
      print("TEXTAREA-INPUT $i: Using reply data: $reply");
      
      final text = reply['data']['text'] ?? '';
      print("TEXTAREA-INPUT $i: Setting text: '$text'");
      if (item.data_text != null) {
        item.data_text!.text = text;
      }
    }
  }

  // To open the link in a browser
  void launchLinkURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  var selectedIndexMap = <int, RxInt>{}.obs;

//   Future<void> detailMsg(String msgId, String messageId) async {
//     final isConnected = await MyUtils.checkInternetConnectivity();
//     if (!isConnected) return;
//     showLoader.value = true;
//
//     var loginToken = await SecureStorage().readSecureData("token");
//     var client = ApiClient();
//
//     await client
//         .openMsgDetail(msgId, messageId, "Bearer $loginToken")
//         .then((value) async {
//       if (value.status == true) {
//         msgItem = value.data!;
//         dataText?.value = dataText!.value;
//         msgBodyList.value = value.data?.msg_body ?? [];
//         isReply = msgItem!.is_reply_done!;
//
//         allWidgetsList.clear();
//
//         for (var msgBody in msgBodyList.value) {
//           for (var data in msgBody.data ?? []) {
//             allWidgetsList.add(data); // Add directly
//           }
//         }
//
//         allWidgetsList.sort((a, b) => (a.ordersno ?? 0).compareTo(b.ordersno ?? 0));
//
// /*
//         for (var msgBody in msgBodyList.value) {
//           switch (msgBody.msg_type) {
//             case "TEXTAREA-INPUT":
//             case 'TEXTAREA-DISPLAY':
//             case 'TEXTAREA-GROUPCHAT':
//             case 'TEXTAREA-INDIVIDUALCHAT':
//               textAreaList.value = msgBody.data ?? [];
//               print("textarea===>>> ${textAreaList.value}");
//               break;
//
//             case "LINK-INPUT":
//             case 'LINK-DISPLAY':
//             case 'LINK-GROUPCHAT':
//             case 'LINK-INDIVIDUALCHAT':
//               linkList.value = msgBody.data ?? [];
//               print("linkList===>>> ${linkList.value}");
//               break;
//
//             case "FILE-INPUT":
//             case 'FILE-DISPLAY':
//             case 'FILE-GROUPCHAT':
//             case 'FILE-INDIVIDUALCHAT':
//               fileInputList.value = msgBody.data ?? [];
//               print("fileList===>>> ${fileInputList.value}");
//               break;
//
//             case "IMAGE-INPUT":
//             case 'IMAGE-DISPLAY':
//             case 'IMAGE-GROUPCHAT':
//             case 'IMAGE-INDIVIDUALCHAT':
//               imageList.value = msgBody.data ?? [];
//               print("imageList===>>> ${imageList.value}");
//               break;
//
//             case "TEXT-INPUT":
//             case 'TEXT-DISPLAY':
//             case 'TEXT-GROUPCHAT':
//             case 'TEXT-INDIVIDUALCHAT':
//               textList.value = msgBody.data ?? [];
//               print("textList===>>> ${textList.value}");
//               break;
//
//             case "TITLE-INPUT":
//             case 'TITLE-DISPLAY':
//             case 'TITLE-GROUPCHAT':
//             case 'TITLE-INDIVIDUALCHAT':
//               titleList.value = msgBody.data ?? [];
//               print("titleList===>>> ${titleList.value}");
//               break;
//
//             case "CAMERA-INPUT":
//             case 'CAMERA-DISPLAY':
//             case 'CAMERA-GROUPCHAT':
//             case 'CAMERA-INDIVIDUALCHAT':
//               cameraInputList.value = msgBody.data ?? [];
//               print("cameraList===>>> ${cameraInputList.value}");
//               break;
//
//             case "YOUTUBE-INPUT":
//             case 'YOUTUBE-DISPLAY':
//             case 'YOUTUBE-GROUPCHAT':
//             case 'YOUTUBE-INDIVIDUALCHAT':
//               youtubeList.value = msgBody.data ?? [];
//               print("youtubeList===>>> ${youtubeList.value}");
//               break;
//
//             case "OPTION-INPUT":
//             case 'OPTION-DISPLAY':
//             case 'OPTION-GROUPCHAT':
//             case 'OPTION-INDIVIDUALCHAT':
//               optionInputList.value = msgBody.data ?? [];
//               print("optionList===>>> ${optionInputList.value}");
//               break;
//
//             case "TEXTBOX-INPUT":
//             case 'TEXTBOX-DISPLAY':
//             case 'TEXTBOX-GROUPCHAT':
//             case 'TEXTBOX-INDIVIDUALCHAT':
//               textBoxList.value = msgBody.data ?? [];
//               inputControllers =
//                   List.generate(textBoxList.length, (index) => TextEditingController());
//               print("textBoxList===>>> ${textBoxList.value}");
//               break;
//
//             case "CHECKBOX-INPUT":
//             case 'CHECKBOX-DISPLAY':
//             case 'CHECKBOX-GROUPCHAT':
//             case 'CHECKBOX-INDIVIDUALCHAT':
//               checkBoxList.value = msgBody.data ?? [];
//               print("checkBoxList===>>> ${checkBoxList.value}");
//               break;
//
//             default:
//               print("Unknown msg_type: ${msgBody.msg_type}");
//           }
//         }
// */
//         if (isReply == 1) {
//           await replyMsgApi(msgId, messageId);
//         } else {
//           isFormReadOnly.value = false;
//           showLoader.value = false;
//           update();
//         }
//       } else {
//         print('Response data is null or invalid: ${value.data}');
//         showLoader.value = false;
//         update();
//       }
//     }).catchError((error, e) {
//       showLoader.value = false;
//       print('Error occurred: $error, $e');
//       update();
//     });
//   }

  Future<void> detailMsg(String msgId, String messageId) async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;
    showLoader.value = true;

    var loginToken = await SecureStorage().readSecureData("token");
    var client = ApiClient();

    await client
        .openMsgDetail(msgId, messageId, "Bearer $loginToken")
        .then((value) async {
      if (value.status == true) {
        msgItem = value.data!;
        dataText?.value = dataText!.value;
        msgBodyList.value = value.data?.msg_body ?? [];
        isReply = msgItem!.is_reply_done!;

        // Clear all lists first
        allWidgetsList.clear();
        optionInputList.clear();
        checkBoxList.clear();
        textBoxList.clear();
        textAreaList.clear();
        cameraInputList.clear();
        fileInputList.clear();
        imageList.clear();
        textList.clear();
        titleList.clear();
        youtubeList.clear();
        linkList.clear();

        // Populate allWidgetsList and individual lists
        for (var msgBody in msgBodyList.value) {
          for (var data in msgBody.data ?? []) {
            allWidgetsList.add(data); // Add to allWidgetsList

            // Also add to individual lists based on msg_type
            switch (msgBody.msg_type) {
              case "OPTION-INPUT":
              case 'OPTION-DISPLAY':
              case 'OPTION-GROUPCHAT':
              case 'OPTION-INDIVIDUALCHAT':
                optionInputList.add(data);
                break;
              case "CHECKBOX-INPUT":
              case 'CHECKBOX-DISPLAY':
              case 'CHECKBOX-GROUPCHAT':
              case 'CHECKBOX-INDIVIDUALCHAT':
                checkBoxList.add(data);
                break;
              case "TEXTBOX-INPUT":
              case 'TEXTBOX-DISPLAY':
              case 'TEXTBOX-GROUPCHAT':
              case 'TEXTBOX-INDIVIDUALCHAT':
                textBoxList.add(data);
                break;
              case "TEXTAREA-INPUT":
              case 'TEXTAREA-DISPLAY':
              case 'TEXTAREA-GROUPCHAT':
              case 'TEXTAREA-INDIVIDUALCHAT':
                textAreaList.add(data);
                break;
              case "CAMERA-INPUT":
              case 'CAMERA-DISPLAY':
              case 'CAMERA-GROUPCHAT':
              case 'CAMERA-INDIVIDUALCHAT':
                cameraInputList.add(data);
                break;
              case "FILE-INPUT":
              case 'FILE-DISPLAY':
              case 'FILE-GROUPCHAT':
              case 'FILE-INDIVIDUALCHAT':
                fileInputList.add(data);
                break;
              case "IMAGE-INPUT":
              case 'IMAGE-DISPLAY':
              case 'IMAGE-GROUPCHAT':
              case 'IMAGE-INDIVIDUALCHAT':
                imageList.add(data);
                break;
              case "TEXT-INPUT":
              case 'TEXT-DISPLAY':
              case 'TEXT-GROUPCHAT':
              case 'TEXT-INDIVIDUALCHAT':
                textList.add(data);
                break;
              case "TITLE-INPUT":
              case 'TITLE-DISPLAY':
              case 'TITLE-GROUPCHAT':
              case 'TITLE-INDIVIDUALCHAT':
                titleList.add(data);
                break;
              case "YOUTUBE-INPUT":
              case 'YOUTUBE-DISPLAY':
              case 'YOUTUBE-GROUPCHAT':
              case 'YOUTUBE-INDIVIDUALCHAT':
                youtubeList.add(data);
                break;
              case "LINK-INPUT":
              case 'LINK-DISPLAY':
              case 'LINK-GROUPCHAT':
              case 'LINK-INDIVIDUALCHAT':
                linkList.add(data);
                break;
            }
          }
        }

        // Sort allWidgetsList by ordersno
        allWidgetsList
            .sort((a, b) => (a.ordersno ?? 0).compareTo(b.ordersno ?? 0));

        // Initialize text controllers for textbox inputs
        inputControllers = List.generate(
            textBoxList.length, (index) => TextEditingController());

        print("=== SORTED ALL WIDGETS LIST ===");
        for (int i = 0; i < allWidgetsList.length; i++) {
          print(
              "$i: ${allWidgetsList[i].msg_type} - msg_body_id: ${allWidgetsList[i].msg_body_id} - ordersno: ${allWidgetsList[i].ordersno}");
        }

        print("=== INDIVIDUAL LISTS ===");
        print("optionInputList length: ${optionInputList.length}");
        print("checkBoxList length: ${checkBoxList.length}");
        print("textBoxList length: ${textBoxList.length}");
        print("textAreaList length: ${textAreaList.length}");
        print("cameraInputList length: ${cameraInputList.length}");
        print("fileInputList length: ${fileInputList.length}");

        if (isReply == 1) {
          await replyMsgApi(msgId, messageId);
        } else {
          isFormReadOnly.value = false;
          showLoader.value = false;
          update();
        }
      } else {
        print('Response data is null or invalid: ${value.data}');
        showLoader.value = false;
        update();
      }
    }).catchError((error, e) {
      showLoader.value = false;
      print('Error occurred: $error, $e');
      update();
    });
  }
  // Future<void> updateAddImage(int index) async {
  //   final isConnected = await MyUtils.checkInternetConnectivity();
  //   if (!isConnected) return;
  //
  //   AddImageResponse? response;
  //   final client = ApiClient();
  //
  //   try {
  //     if (index < images.length && images[index].isNotEmpty) {
  //       String imagePath = images[index].first; // Get the first image from the list
  //       response = await client.addImageApi(File(imagePath));
  //
  //       if (response != null && response.status == "success") {
  //         imageUrl = response.url.toString();
  //         print("ImageUrl response=====>${imageUrl}");
  //         print('Image added successfully for index $index: ${images[index]}');
  //       } else {
  //         print(
  //             "Failed to update profile. Response: ${response?.message ?? 'No response'}");
  //       }
  //     } else {
  //       print("No images available for index $index");
  //     }
  //   } catch (e) {
  //     print("Exception: $e");
  //   }
  // }

  // Future<void> updateAddImage(int index) async {
  //   final isConnected = await MyUtils.checkInternetConnectivity();
  //   if (!isConnected) return;
  //
  //   final client = ApiClient();
  //
  //   // Create a list to store all uploaded image URLs for this index
  //   List<String> uploadedUrls = [];
  //
  //   try {
  //     if (index < images.length && images[index].isNotEmpty) {
  //       for (String imagePath in images[index]) {
  //         AddImageResponse? response = await client.addImageApi(File(imagePath));
  //
  //         if (response != null && response.status == "success") {
  //           uploadedUrls.add(response.url.toString());
  //           print("Image uploaded: ${response.url}");
  //         }
  //       }
  //
  //       // Store all uploaded URLs for this camera input
  //       if (uploadedUrls.isNotEmpty) {
  //         // Initialize if needed
  //         if (imageUrls.length <= index) {
  //           for (int i = imageUrls.length; i <= index; i++) {
  //             imageUrls.add([]);
  //           }
  //         }
  //
  //         imageUrls[index] = uploadedUrls;
  //         print("All images uploaded for index $index: ${imageUrls[index]}");
  //       }
  //     }
  //   } catch (e) {
  //     print("Exception in updateAddImage: $e");
  //   }
  // }

  Future<void> updateAddImage(int index) async {
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;

    final client = ApiClient();

    try {
      if (index < images.length && images[index].isNotEmpty) {
        // Get the most recently added image
        String imagePath = images[index].last;

        AddImageResponse? response = await client.uploadFileApi(File(imagePath));

        if (response != null && response.status == "success") {
          // Ensure imageUrls list is long enough
          while (imageUrls.length <= index) {
            imageUrls.add([]);
          }

          // Add the new URL to the list for this index
          imageUrls[index].add(response.url.toString());

          print("Image uploaded: ${response.url}");
          print("All images for index $index: ${imageUrls[index]}");
        } else {
          print(
              "Failed to upload image. Response: ${response?.message ?? 'No response'}");
        }
      }
    } catch (e) {
      print("Exception in updateAddImage: $e");
    }
  }

// Add this list to store uploaded image URLs
  var imageUrls = <List<String>>[].obs;

  // String formatDate(String dateString) {
  //   if (dateString.isEmpty) return "";
  //   try {
  //     DateTime parsedDate = DateTime.parse(dateString);
  //
  //     String formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //     String formattedTime = DateFormat('HH:mm:ss').format(parsedDate);
  //
  //     return '$formattedDate $formattedTime';
  //   } catch (e) {
  //     return "";
  //   }
  // }

  String formatDate(String dateString) {
    if (dateString.isEmpty) return "";
    try {
      DateTime utcDate = DateTime.parse(dateString);
      DateTime localDate = utcDate.toLocal(); // Convert to local time

      return DateFormat('dd-MM-yyyy hh:mm a')
          .format(localDate); // Format in desired pattern
    } catch (e) {
      print("Date parsing error: $e");
      return "";
    }
  }

  // Future<void> sendReply() async {
  //   if (!validateRequiredFields()) {
  //     return; // Stop if validation fails
  //   }
  //   final isConnected = await MyUtils.checkInternetConnectivity();
  //   if (!isConnected) return;
  //
  //   final client = ApiClient();
  //   var mobileNo = await SecureStorage().readSecureData("mobile_no");
  //
  //   final filteredCheckBoxOptions = checkBoxOptions
  //       .asMap()
  //       .entries
  //       .where((entry) => entry.value)
  //       .map((entry) => entry.key)
  //       .toList();
  //
  //   final selectedCheckboxMap = Map.fromIterable(
  //     filteredCheckBoxOptions,
  //     key: (item) => item.toString(),
  //     value: (item) => true,
  //   );
  //
  //   final selectedOptionMap = Map.fromIterable(
  //     selectOptions.keys,
  //     key: (item) => item.toString(),
  //     value: (item) => selectOptions[item],
  //   );
  //
  //   final allReplyBodies = <Map<String, dynamic>>[
  //     ...List.generate(optionInputList.length, (index) {
  //       final optionInputItem = optionInputList[index];
  //       final selectedOption = selectedIndexMap[index]?.value;
  //
  //       final filteredSelectedOption = selectedOption != null
  //           ? [
  //               (optionInputItem.data_text?.options?[selectedOption!]?.option ?? "")
  //                   .toString()
  //             ]
  //           : [""];
  //
  //       return {
  //         "msg_body_id": optionInputItem.msg_body_id ?? 0,
  //         "msg_type": "OPTION-INPUT",
  //         "data_reply_text": selectedOption != null
  //             ? "{\"selected\": ${jsonEncode(filteredSelectedOption)}}"
  //             : "{}",
  //       };
  //     }),
  //     ...List.generate(checkBoxList.length, (index) {
  //       final checkBoxItem = checkBoxList[index];
  //
  //       final selectedValues = checkBoxItem.data_text?.options
  //               ?.where((option) => option?.isSelect == true)
  //               .map((option) => option?.option)
  //               .toList() ??
  //           [];
  //
  //       return {
  //         "msg_body_id": checkBoxItem.msg_body_id,
  //         "msg_type": "CHECKBOX-INPUT",
  //         "data_reply_text": selectedValues.isNotEmpty
  //             ? "{\"selected\":${jsonEncode(selectedValues)}}"
  //             : "{}",
  //       };
  //     }),
  //     ...List.generate(textBoxList.length, (index) {
  //       final controller = inputControllers[index];
  //       final textValue =
  //           controller.text.isNotEmpty ? "{\"text\":\"${controller.text}\"}" : "{}";
  //
  //       final originalMsgBodyId = textBoxList[index].msg_body_id;
  //
  //       return {
  //         "msg_body_id": originalMsgBodyId,
  //         "msg_type": "TEXTBOX-INPUT",
  //         "data_reply_text": textValue,
  //       };
  //     }),
  //     ...List.generate(textAreaList.length, (index) {
  //       final textArea = textAreaList[index];
  //       final textValue = textArea.data_text?.text ?? '';
  //
  //       return {
  //         "msg_body_id": textArea.msg_body_id,
  //         "msg_type": "TEXTAREA-INPUT",
  //         "data_reply_text": textValue.isNotEmpty ? "{\"text\":\"${textValue}\"}" : "{}",
  //       };
  //     }),
  //     ...List.generate(cameraInputList.length, (index) {
  //       final cameraItem = cameraInputList[index];
  //       final imageUrl = imageUrls.length > index && imageUrls[index].isNotEmpty
  //           ? imageUrls[index].first // or join all URLs if multiple images are supported
  //           : '';
  //
  //       return {
  //         "msg_body_id": cameraItem.msg_body_id,
  //         "msg_type": "CAMERA-INPUT",
  //         "data_reply_text":
  //             imageUrl.isNotEmpty ? "{\"imageURIsave\":\"${imageUrl}\"}" : "{}",
  //       };
  //     }),
  //     ...List.generate(fileInputList.length, (index) {
  //       final fileItem = fileInputList[index];
  //       final fileUrl = fileUrls.length > index ? fileUrls[index] : '';
  //       return {
  //         "msg_body_id": fileItem.msg_body_id,
  //         "msg_type": "FILE-INPUT",
  //         "data_reply_text":
  //             fileUrl.isNotEmpty ? "{\"imageURIsave\":\"${fileUrl}\"}" : "{}",
  //       };
  //     }),
  //   ];
  //
  //   final filteredReplyBodies = allReplyBodies
  //       .where((reply) =>
  //           reply['data_reply_text'] != "{}" &&
  //           reply['data_reply_text'] != "{\"selected\":}")
  //       .toList();
  //
  //   final request = {
  //     "msg_id": msgId,
  //     "mobile_no": mobileNo,
  //     "student_main_id": studentMainId,
  //     "sended_msg_id": messageId,
  //     "student_number": studentNumber,
  //     "replyBodies": filteredReplyBodies,
  //   };
  //
  //   print("sending data request---${request}");
  //
  //
  //   try {
  //     var loginToken = await SecureStorage().readSecureData("token");
  //     print("sending data---${filteredReplyBodies}");
  //     print("sending data request---${request}");
  //
  //     // PRINT THE REQUEST HERE
  //     print("SEND REPLY REQUEST: ${jsonEncode(request)}");
  //     final response = await client.sendReply(request, "Bearer $loginToken");
  //
  //     if (response != null && response.status == true) {
  //       isSubmit.value = false;
  //       detailMsg(msgId!, messageId!);
  //
  //       print("submit===>\${isSubmit.value}");
  //       print("Message sent successfully!");
  //       MyUtils.showToast(message: "Message sent successfully!");
  //     } else {
  //       print("Failed to send message: \${response?.message ?? 'No response'}");
  //     }
  //   } catch (e, stacktrace) {
  //     print("Error sending message: $e,$stacktrace");
  //   }
  // }

  Future<void> sendReply() async {
    print('line 1247');
    print('Starting sendReply validation...');
    if (!validateRequiredFields()) {
      print('Validation failed - stopping sendReply');
      return; // Stop if validation fails
    }
    print('line 1251 - Validation passed, proceeding with reply');
    final isConnected = await MyUtils.checkInternetConnectivity();
    if (!isConnected) return;

    final client = ApiClient();
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    // Create a map to store data for each msg_body_id for quick lookup
    Map<int, Map<String, dynamic>> replyDataMap = {};

    print("=== PROCESSING WIDGETS IN ORDER ===");

    // Process widgets in the correct order from allWidgetsList
    for (int i = 0; i < allWidgetsList.length; i++) {
      final widget = allWidgetsList[i];
      print(
          "Processing widget: ${widget.msg_type} - msg_body_id: ${widget.msg_body_id}");

      // Check if this is an input widget that needs reply data
      if (widget.msg_type?.contains('OPTION') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in optionInputList by msg_body_id
        final optionIndex = optionInputList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("OPTION-INPUT: Found at index $optionIndex");
        print(
            "OPTION-INPUT: selectedIndexMap keys: ${selectedIndexMap.keys.toList()}");
        print(
            "OPTION-INPUT: selectedIndexMap for index $optionIndex: ${selectedIndexMap[optionIndex]?.value}");

        if (optionIndex != -1) {
          final optionWidget = optionInputList[optionIndex];
          final selectedIndex = selectedIndexMap[optionIndex]?.value;

          if (selectedIndex != null) {
            final selectedOption =
                optionWidget.data_text?.options?[selectedIndex]?.option ?? '';
            if (selectedOption.isNotEmpty) {
              replyDataMap[widget.msg_body_id ?? 0] = {
                'msg_body_id': widget.msg_body_id,
                'msg_type': widget.msg_type,
                'data_reply_text': jsonEncode({
                  'selected': [selectedOption]
                })
              };
              print("OPTION-INPUT: Added reply data: $selectedOption");
            } else {
              print("OPTION-INPUT: Selected option is empty");
            }
          } else {
            print(
                "OPTION-INPUT: No selected index found for optionIndex $optionIndex");
          }
        } else {
          print("OPTION-INPUT: Widget not found in optionInputList");
        }
      } else if (widget.msg_type?.contains('CHECKBOX') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in checkBoxList by msg_body_id
        final checkboxIndex = checkBoxList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("CHECKBOX-INPUT: Found at index $checkboxIndex");

        if (checkboxIndex != -1) {
          final checkboxWidget = checkBoxList[checkboxIndex];
          print(
              "CHECKBOX-INPUT: Options count: ${checkboxWidget.data_text?.options?.length ?? 0}");

          // Debug: Print all options and their selection status
          for (int j = 0;
              j < (checkboxWidget.data_text?.options?.length ?? 0);
              j++) {
            final option = checkboxWidget.data_text?.options?[j];
            print(
                "CHECKBOX-INPUT: Option $j: ${option?.option} - isSelect: ${option?.isSelect}");
          }

          final selectedOptions = checkboxWidget.data_text?.options
                  ?.where((option) => option?.isSelect == true)
                  .map((option) => option?.option ?? '')
                  .toList() ??
              [];

          print("CHECKBOX-INPUT: Selected options: $selectedOptions");

          if (selectedOptions.isNotEmpty) {
            replyDataMap[widget.msg_body_id ?? 0] = {
              'msg_body_id': widget.msg_body_id,
              'msg_type': widget.msg_type,
              'data_reply_text': jsonEncode({'selected': selectedOptions})
            };
            print("CHECKBOX-INPUT: Added reply data: $selectedOptions");
          } else {
            print("CHECKBOX-INPUT: No options selected");
          }
        } else {
          print("CHECKBOX-INPUT: Widget not found in checkBoxList");
        }
      } else if (widget.msg_type?.contains('TEXTBOX') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in textBoxList by msg_body_id
        final textboxIndex = textBoxList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("TEXTBOX-INPUT: Found at index $textboxIndex");

        if (textboxIndex != -1) {
          final textboxWidget = textBoxList[textboxIndex];
          final text = inputControllers.length > textboxIndex
              ? inputControllers[textboxIndex].text
              : '';

          if (text.isNotEmpty) {
            replyDataMap[widget.msg_body_id ?? 0] = {
              'msg_body_id': widget.msg_body_id,
              'msg_type': widget.msg_type,
              'data_reply_text': jsonEncode({'text': text})
            };
            print("TEXTBOX-INPUT: Added reply data: $text");
          }
        } else {
          print("TEXTBOX-INPUT: Widget not found in textBoxList");
        }
      } else if (widget.msg_type?.contains('TEXTAREA') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in textAreaList by msg_body_id
        final textareaIndex = textAreaList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("TEXTAREA-INPUT: Found at index $textareaIndex");

        if (textareaIndex != -1) {
          final textareaWidget = textAreaList[textareaIndex];
          final text = textareaWidget.data_text?.text ?? '';

          if (text.isNotEmpty) {
            replyDataMap[widget.msg_body_id ?? 0] = {
              'msg_body_id': widget.msg_body_id,
              'msg_type': widget.msg_type,
              'data_reply_text': jsonEncode({'text': text})
            };
            print("TEXTAREA-INPUT: Added reply data: $text");
          }
        } else {
          print("TEXTAREA-INPUT: Widget not found in textAreaList");
        }
      } else if (widget.msg_type?.contains('CAMERA') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in cameraInputList by msg_body_id
        final cameraIndex = cameraInputList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("CAMERA-INPUT: Found at index $cameraIndex");

        if (cameraIndex != -1) {
          final cameraWidget = cameraInputList[cameraIndex];
          final imageUrl = imageUrls.length > cameraIndex &&
                  imageUrls[cameraIndex].isNotEmpty
              ? imageUrls[cameraIndex].first
              : '';

          if (imageUrl.isNotEmpty) {
            replyDataMap[widget.msg_body_id ?? 0] = {
              'msg_body_id': widget.msg_body_id,
              'msg_type': widget.msg_type,
              'data_reply_text': jsonEncode({'imageURIsave': imageUrl})
            };
            print("CAMERA-INPUT: Added reply data: $imageUrl");
          }
        } else {
          print("CAMERA-INPUT: Widget not found in cameraInputList");
        }
      } else if (widget.msg_type?.contains('FILE') == true && (widget.msg_type?.contains('INPUT') == true || widget.msg_type?.contains('INDIVIDUALCHAT') == true || widget.msg_type?.contains('GROUPCHAT') == true)) {
        // Find the widget in fileInputList by msg_body_id
        final fileIndex = fileInputList
            .indexWhere((item) => item.msg_body_id == widget.msg_body_id);
        print("FILE-INPUT: Found at index $fileIndex");

        if (fileIndex != -1) {
          final fileWidget = fileInputList[fileIndex];
          final fileUrl =
              fileUrls.length > fileIndex ? fileUrls[fileIndex] : '';

          if (fileUrl.isNotEmpty) {
            replyDataMap[widget.msg_body_id ?? 0] = {
              'msg_body_id': widget.msg_body_id,
              'msg_type': widget.msg_type,
              'data_reply_text': jsonEncode({'imageURIsave': fileUrl})
            };
            print("FILE-INPUT: Added reply data: $fileUrl");
          }
        } else {
          print("FILE-INPUT: Widget not found in fileInputList");
        }
      } else {
        // These are display-only widgets, no reply needed
        print("${widget.msg_type}: Display-only widget, skipping");
      }
    }

    print("=== REPLY DATA MAP ===");
    replyDataMap.forEach((key, value) {
      print("$key: $value");
    });

    // Convert map to list in the correct order
    List<Map<String, dynamic>> replyBodies = [];
    for (final widget in allWidgetsList) {
      if (replyDataMap.containsKey(widget.msg_body_id)) {
        replyBodies.add(replyDataMap[widget.msg_body_id]!);
      }
    }

    print("=== FINAL REPLY BODIES ===");
    for (int i = 0; i < replyBodies.length; i++) {
      print("$i: ${replyBodies[i]}");
    }
    
    if (replyBodies.isEmpty) {
      print("WARNING: No reply bodies collected! This will cause the API to fail.");
      print("Debug info:");
      print("- allWidgetsList length: ${allWidgetsList.length}");
      print("- optionInputList length: ${optionInputList.length}");
      print("- checkBoxList length: ${checkBoxList.length}");
      print("- textBoxList length: ${textBoxList.length}");
      print("- textAreaList length: ${textAreaList.length}");
      print("- cameraInputList length: ${cameraInputList.length}");
      print("- fileInputList length: ${fileInputList.length}");
      print("- selectedIndexMap keys: ${selectedIndexMap.keys.toList()}");
      print("- inputControllers length: ${inputControllers.length}");
      print("- imageUrls length: ${imageUrls.length}");
      print("- fileUrls length: ${fileUrls.length}");
    }

    final request = {
      "msg_id": msgId,
      "mobile_no": mobileNo,
      "student_main_id": studentMainId,
      "sended_msg_id": messageId,
      "student_number": studentNumber,
      "replyBodies": replyBodies,
    };

    print("sending data request---$request");

    try {
      var loginToken = await SecureStorage().readSecureData("token");
      final response = await client.sendReply(request, "Bearer $loginToken");

      if (response != null && response.status == true) {
        isSubmit.value = false;
        detailMsg(msgId!, messageId!);
        print("Message sent successfully!");
        Get.snackbar("Success", "Message sent successfully!");
      } else {
        print("Failed to send message: ${response?.message ?? 'No response'}");
        Get.snackbar("Error", "Failed to send message");
      }
    } catch (e, stacktrace) {
      print("Error sending message: $e,$stacktrace");
      Get.snackbar("Error", "Failed to send message");
    }
  }

  bool validateRequiredFields() {
    print('=== VALIDATING REQUIRED FIELDS ===');
    bool hasErrors = false;

    // Validate Option Inputs
    print('Validating ${optionInputList.length} option inputs...');
    for (int i = 0; i < optionInputList.length; i++) {
      final item = optionInputList[i];
      print('Option $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
      if (item.is_reply_required == 1) {
        print('Option $i is required - checking selection...');
        print('selectedIndexMap contains key $i: ${selectedIndexMap.containsKey(i)}');
        print('selectedIndexMap[$i] value: ${selectedIndexMap[i]?.value}');
        if (!selectedIndexMap.containsKey(i) ||
            selectedIndexMap[i]?.value == null) {
          print('Option $i validation FAILED - no selection');
          hasErrors = true;
          break;

          // Get.snackbar(
          //   "Required Field",
          //   "${item.data_text?.title ?? 'This field'} is required",
          //   backgroundColor: Colors.red,
          //   colorText: Colors.white,
          // );
          // return false;
        } else {
          print('Option $i validation PASSED');
        }
      }
    }

    if (!hasErrors) {
      // Validate Checkbox Inputs
      print('Validating ${checkBoxList.length} checkbox inputs...');
      for (int i = 0; i < checkBoxList.length; i++) {
        final item = checkBoxList[i];
        print('Checkbox $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
        if (item.is_reply_required == 1) {
          print('Checkbox $i is required - checking selections...');
          final hasSelection = item.data_text?.options
                  ?.any((option) => option?.isSelect == true) ??
              false;
          print('Checkbox $i has selection: $hasSelection');
          if (!hasSelection) {
            print('Checkbox $i validation FAILED - no selection');
            hasErrors = true;
            break;

            // Get.snackbar(
            //   "Required Field",
            //   "${item.data_text?.title ?? 'This field'} is required",
            //   backgroundColor: Colors.red,
            //   colorText: Colors.white,
            // );
            // return false;
          } else {
            print('Checkbox $i validation PASSED');
          }
        }
      }
    }

    if (!hasErrors) {
      // Validate TextBox Inputs
      print('Validating ${textBoxList.length} textbox inputs...');
      for (int i = 0; i < textBoxList.length; i++) {
        final item = textBoxList[i];
        print('Textbox $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
        if (item.is_reply_required == 1) {
          final text = inputControllers.length > i ? inputControllers[i].text : '';
          print('Textbox $i text: "$text"');
          if (text.isEmpty) {
            print('Textbox $i validation FAILED - empty text');
            hasErrors = true;
            break;

            // Get.snackbar(
            //   "Required Field",
            //   "${item.data_text?.title ?? 'This field'} is required",
            //   backgroundColor: Colors.red,
            //   colorText: Colors.white,
            // );
            // return false;
          } else {
            print('Textbox $i validation PASSED');
          }
        }
      }
    }

    if (!hasErrors) {
      // Validate TextArea Inputs
      print('Validating ${textAreaList.length} textarea inputs...');
      for (int i = 0; i < textAreaList.length; i++) {
        final item = textAreaList[i];
        print('Textarea $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
        if (item.is_reply_required == 1) {
          final text = item.data_text?.text ?? '';
          print('Textarea $i text: "$text"');
          if (text.isEmpty) {
            print('Textarea $i validation FAILED - empty text');
            hasErrors = true;
            break;

            // Get.snackbar(
            //   "Required Field",
            //   "${item.data_text?.title ?? 'This field'} is required",
            //   backgroundColor: Colors.red,
            //   colorText: Colors.white,
            // );
            // return false;
          } else {
            print('Textarea $i validation PASSED');
          }
        }
      }
    }

    if (!hasErrors) {
      // Validate File Inputs
      print('Validating ${fileInputList.length} file inputs...');
      for (int i = 0; i < fileInputList.length; i++) {
        final item = fileInputList[i];
        print('File $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
        if (item.is_reply_required == 1) {
          final fileUrl = fileUrls.length > i ? fileUrls[i] : '';
          print('File $i URL: "$fileUrl"');
          if (fileUrl.isEmpty) {
            print('File $i validation FAILED - no file');
            hasErrors = true;
            break;

            // Get.snackbar(
            //   "Required Field",
            //   "${item.msg_type?.toLowerCase() ?? 'This field'} is required",
            //   backgroundColor: Colors.red,
            //   colorText: Colors.white,
            // );
            // return false;
          } else {
            print('File $i validation PASSED');
          }
        }
      }
    }

    if (!hasErrors) {
      // Validate Camera Inputs
      print('Validating ${cameraInputList.length} camera inputs...');
      for (int i = 0; i < cameraInputList.length; i++) {
        final item = cameraInputList[i];
        print('Camera $i: is_reply_required=${item.is_reply_required}, title=${item.data_text?.title}');
        if (item.is_reply_required == 1) {
          final imageUrl = imageUrls.length > i && imageUrls[i].isNotEmpty ? imageUrls[i].first : '';
          print('Camera $i URL: "$imageUrl"');
          if (imageUrl.isEmpty) {
            print('Camera $i validation FAILED - no image');
            hasErrors = true;
            break;

            // Get.snackbar(
            //   "Required Field",
            //   "${item.data_text?.title ?? 'This field'} is required",
            //   backgroundColor: Colors.red,
            //   colorText: Colors.white,
            // );
            // return false;
          } else {
            print('Camera $i validation PASSED');
          }
        }
      }
    }

    if (hasErrors) {
      print('=== VALIDATION RESULT: FAILED ===');
      Get.snackbar(
        "Required Fields",
        "Please complete all required fields marked with *",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(5),
        borderRadius: 8,
      );
      return false;
    }

    print('=== VALIDATION RESULT: PASSED ===');
    return true;
  }
}
