import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:e_messenger/app/networking/api_client.dart';
// import 'package:e_messenger/app/response_model/get_individual_message_response/get_individual_message_response.dart';
import 'package:e_messenger/app/utils/validation_utils.dart';
import 'package:external_path/external_path.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:url_launcher/url_launcher.dart';
import 'package:video_compress/video_compress.dart';

import '../../../secure_storage.dart';
import '../../response_model/add_image_response/add_image_response.dart';
import '../../response_model/get_message_response/get_message_response.dart';

class ChatController extends GetxController {
  final ImagePicker picker = ImagePicker(); // ImagePicker instance
  RxList<GetMessageResponse> messageList = <GetMessageResponse>[].obs;
  RxList<GetData> getData = <GetData>[].obs;
  RxList<FiveNumbersDetails> fiveMember = <FiveNumbersDetails>[].obs;
  SenderDetails? senderDetails;
  final ScrollController scrollController = ScrollController();
  RxBool hasFetchedMessages = false.obs; // Flag to check if messages have been fetched
  RxBool hasLoad = false.obs;
  TextEditingController texController = TextEditingController();
  Timer? timer; // Timer instance for periodic API calls
  var isTextNotEmpty = false.obs; // for text controller
  String msgId = "";
  String chatType = "";
  String title = "";
  int studentNumber = 0;
  String studentName = "";
  var senderId = 0;
  var colorSTu;
  Timer? debounce;
  var isLoading = false.obs;

  // Variables for picked file
  Rx<File?> pickedFile = Rx<File?>(null); // Unified variable for file (image/document)
  RxString pickedFileName = ''.obs;
  RxString pickedFileType = ''.obs;
  var msgType = ''.obs;
  SocketService socketService = SocketService();

  @override
  void onInit() {
    // Initialize variables from Get arguments
    msgId = Get.arguments['msgId'];
    chatType = Get.arguments['msgType'];
    title = Get.arguments['title'];
    senderId = Get.arguments['studentMainId'];
    studentNumber = Get.arguments['studentNumber'];
    studentName = Get.arguments['studentName'];
    colorSTu = Get.arguments['idColor'];
    print("COLOR:: ${colorSTu}");
    GetMessages();
    getData.listen((data) {
      scrollToBottomOnNewMessage();
    });

    print("senderid-----------${senderId}");
    print("title-----------${title}");
    super.onInit();
    socketService.connect(); // Connect to the socket server
    texController.addListener(() {
      isTextNotEmpty.value = texController.text.isNotEmpty;
    });
    String myStudentNumber = studentName.toString();
    // Listen for incoming messages
    SocketService.socket.on('receive_message', (data) {
      Map<String, dynamic> senderDetail = jsonDecode(data["sender_detail"]);
      //int senderStudentNumber = int.tryParse(senderDetail["student_name"].toString()) ?? 0;
      String studentName = senderDetail["student_name"];
      if (studentName != myStudentNumber) {
        getData.add(GetData(
          msg_id: data["msg_id"],
          chat_type: data["chat_type"],
          senderDetails: SenderDetails(
            student_name: studentName,
            student_number: senderDetail["student_number"],
            color: senderDetail["color"],
          ),
          group_id: data["group_id"],
          chat_msg_id: null,
          link: data["link"],
          message: data["message"],
          mobile_no: data["mobile_no"],
          msg_type: data["msg_type"],
          receiver_id: data["receiver_id"],
          receiverDetails: data["receiverDetails"],
          sent_at: data["sent_at"].toString(),
        ));
        update();
        scrollToBottomOnOpen();
        update();
        print("New message added: ${data}");
      } else {
        update();
        print("Message from self ignored: ${studentName}");
      }
      print("newmessage---${data}");
    });
  }

  void scrollToBottomOnNewMessage() {
    if (scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 200), () {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    } else {
      // In case scrollController isn't attached yet
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
        }
      });
    }
  }

  void scrollToBottomOnOpen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  // void scrollToBottomOnNewMessage() {
  //   // Only scroll when the list is not empty
  //   if (getData.isNotEmpty && scrollController.hasClients) {
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       scrollController.animateTo(
  //         scrollController.position.maxScrollExtent,
  //         duration: const Duration(milliseconds: 200),
  //         curve: Curves.easeOut,
  //       );
  //     });
  //   }
  // }
  //
  // void scrollToBottomOnOpen() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (scrollController.hasClients) {
  //       scrollController.animateTo(
  //         scrollController.position.maxScrollExtent,
  //         duration: const Duration(milliseconds: 100),
  //         curve: Curves.easeOut,
  //       );
  //     }
  //   });
  // }

  //final Color randomColor = getRandomColor();
  Color getRandomColor() {
    final Random random = Random();
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  // Function to pick image from camera
  Future<void> pickImageFromCamera() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      pickedFile.value = File(image.path); // Store as File
      pickedFileName.value = image.name;
      pickedFileType.value = "image"; // Set the file type as image
      print("Image selected from camera: ${image.path}");
    }
  }

  // Function to pick image from gallery
  Future<void> pickImageFromGallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      pickedFile.value = File(image.path); // Store as File
      pickedFileName.value = image.name;
      pickedFileType.value = "image"; // Set the file type as image
      print("Image selected from gallery: ${image.path}");
    }
  }

  @override
  void onClose() {
    // Cancel the timer when the controller is disposed
    timer?.cancel();
    scrollController.dispose();
    socketService.disconnect(); // Disconnect when done
    super.onClose();
  }

  // Function to pick a document
  Future<void> pickDocument() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      // Store the picked file as a File
      pickedFile.value = File(result.files.single.path ?? '');

      // Get the picked file's name
      pickedFileName.value = result.files.single.name;

      // Get the file extension
      String fileExtension = result.files.single.extension?.toLowerCase() ?? '';

      // Set pickedFileType based on the file extension
      if (fileExtension == 'pdf') {
        pickedFileType.value = 'pdf'; // Set file type to 'pdf'
      } else if (['doc', 'docx'].contains(fileExtension)) {
        pickedFileType.value = 'doc';
      } else if (['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'].contains(fileExtension)) {
        pickedFileType.value = 'image';
      } else if (['mp4', 'avi', 'mov', 'wmv', 'flv', 'mkv'].contains(fileExtension)) {
        pickedFileType.value = 'video';
      } else if (['mp3', 'wav', 'aac', 'ogg', 'flac'].contains(fileExtension)) {
        pickedFileType.value = 'audio';
      } else if (['zip', 'rar', '7z', 'tar'].contains(fileExtension)) {
        pickedFileType.value = 'archive';
      } else if (['txt', 'rtf'].contains(fileExtension)) {
        pickedFileType.value = 'text';
      } else {
        pickedFileType.value = fileExtension.isNotEmpty ? fileExtension : 'file';
      }


      print("File selected: ${pickedFileName.value}, Type: ${pickedFileType.value}, Extension: $fileExtension");
    }
  }

  void messageSendOnlyOnce() {
    if (debounce?.isActive ?? false) {
      debounce?.cancel();
    }
    debounce = Timer(const Duration(milliseconds: 300), () {
      sendMessageSocket();
      isTextNotEmpty.value = false;
      //sendMessage();
    });
  }

  // Function to clear the picked file
  void clearPickedFile() {
    pickedFile.value = null;
    pickedFileName.value = '';
    pickedFileType.value = '';
  }

  // Function to upload the file (image/document)
  Future<String?> uploadFile() async {
    AddImageResponse? response;
    final client = ApiClient();
    try {
      isLoading.value = true;
      print("Uploading file: ${pickedFileName.value}");

      // 👇 Compress video before upload
      if (pickedFileType.value == "video" && pickedFile.value != null) {
        final compressed = await compressVideo(pickedFile.value!);
        if (compressed != null) {
          pickedFile.value = compressed;
        }
      }

      response = await client.uploadFileApi(pickedFile.value!);
      await VideoCompress.deleteAllCache();
      if (response != null && (response.url ?? '').isNotEmpty && response.status == "success") {
        final fileUrl = response.url.toString();
        //    clearPickedFile(); // Clear the picked file after sending
        return fileUrl; // Return the file URL
      } else {
        MyUtils.showToast(message: "File upload failed");
        print("Failed to upload file. Response: ${response?.message ?? 'No response'}");
        return null; // Return null if upload failed
      }
    } catch (e) {
      print("Exception while uploading file: $e");
      return null; // Return null on exception
    } finally {
      isLoading.value = false; // Stop loading
    }
  }

  Future<void> sendMessage(String? fileUrl, String? messageType) async {
    //String? fileUrl; // Variable to store the file URL
    String messageType = "TEXT"; // Default to text if no file is picked

    if (fileUrl != null) {
      // fileUrl = await fileUrl; // Upload file first, get the URL
      messageType = pickedFileType.value.toUpperCase(); // Ensure type consistency (e.g., PDF, DOCX)
      print("File Uploaded in api groupchat: $fileUrl, Type: $messageType");
      print("FileUrl====>${fileUrl}");
    }
    print("pickedFileType before sending message: ${pickedFileType.value}");

    // Handle different file types
    if (pickedFileType.value == 'pdf') {
      messageType = 'PDF';
    } else if (pickedFileType.value == 'doc') {
      messageType = "DOC";
    } else if (pickedFileType.value == 'docx') {
      messageType = "DOCX";
    } else if (pickedFileType.value == "image") {
      messageType = "IMAGE";
    } else if (pickedFileType.value == "video") {
      messageType = "VIDEO";
    } else if (pickedFileType.value == "audio") {
      messageType = "AUDIO";
    } else if (pickedFileType.value == "archive") {
      messageType = "ARCHIVE";
    } else if (pickedFileType.value == "text") {
      messageType = "TEXT_FILE";
    } else {
      // For any other file type, use the extension as message type
      messageType = pickedFileType.value.toUpperCase();
    }

    await sendMessageWithType(fileUrl, messageType);
    // if (pickedFileType.value == 'pdf') {
    //   print("Sending PDF file: ${pickedFileName.value}");
    //   messageType = 'PDF';
    //
    //   await sendMessageWithType(fileUrl, messageType);
    // } else if (pickedFileType.value == 'doc') {
    //   print("Sending DOC file: ${pickedFileName.value}");
    //   messageType = "DOC";
    //   await sendMessageWithType(fileUrl, messageType);
    // } else if (pickedFileType.value == 'docx') {
    //   print("Sending DOCX file: ${pickedFileName.value}");
    //   messageType = "DOCX";
    //   await sendMessageWithType(fileUrl, messageType);
    // } else if (pickedFileType.value == "image") {
    //   print("Sending Image file type: ${pickedFileName.value}");
    //   messageType = "IMAGE";
    //   await sendMessageWithType(fileUrl, messageType);
    // } else if (pickedFile.value == null || pickedFileType.value == "unknown") {
    //   await sendMessageWithType(fileUrl, messageType);
    // }
  }

//api calling
  Future<void> sendMessageWithType(String? fileUrl, fileType) async {
    final client = ApiClient();
    var loginToken = await SecureStorage().readSecureData("token");
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    // Log pickedFileType to debug
    print("pickedFileType inside sendMessageWithType: ${pickedFileType.value}");

    // Determine message type based on the presence of fileUrl and pickedFileType
    String msgType = fileType != null ? fileType : "TEXT";
    String currentTime = DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now());
    int rgbValue = colorSTu.value & 0xFFFFFF;
    print("rgb color convert:: ${rgbValue}");
    print("rgb color convert:: ${rgbValue.runtimeType}");
    print("rgb color convert:: ${colorSTu}");
    print("rgb color convert:: ${colorSTu.runtimeType}");

    Map<String, dynamic> data = {"msg_id": msgId, "chat_type": chatType, "link": fileUrl, "msg_type": msgType, "sender_id": senderId, "sender_detail": "{\"student_name\":\"$studentName\",\"student_number\":\"$studentNumber\", \"color\":\"$rgbValue\" }", "mobile_no": mobileNo, "receiver_id": null, "group_id": msgId, "message": texController.text, "sent_at": currentTime, "chat_id": null};
    print("messageApi---${data}");
    print("msgType before sending message: $msgType");
    try {
      final response = await client.sendMsg(
        data,
        "Bearer $loginToken",
      );
      print("msgType before sending message: $msgType");
      if (response.status == true) {
        texController.clear();
        clearPickedFile();
        update();
        // Clear text controller after sending
        //await GetMessages(); // Refresh the chat after sending
      } else {
        print("Failed to send message: ${response?.message ?? 'No response'}");
      }
    } catch (e, stacktrace) {
      print("Error sending message: $e, $stacktrace");
    }
  }

  Future<File?> compressVideo(File original) async {
    try {
      // Show progress indicator (optional)
      print("Compressing video: ${original.path}");
      final info = await VideoCompress.compressVideo(
        original.path,
        quality: VideoQuality.MediumQuality, // Choose between Low, Medium, High
        deleteOrigin: false, // keep original
      );
      if (info != null && info.file != null) {
        print("✅ Video compressed: ${info.file!.path} (${info.filesize} bytes)");
        return info.file!;
      }
      print("⚠️ Compression failed, returning original video.");
      return original;
    } catch (e) {
      print("❌ Error compressing video: $e");
      return original; // fallback
    }
  }

  Future<void> sendMessageSocket() async {
    String? fileUrl;
    String messageType = "TEXT";

    if (pickedFile.value != null) {
      fileUrl = await uploadFile();
      messageType = pickedFileType.value.toUpperCase(); // Ensure type consistency (e.g., PDF, DOCX)
      print("File Uploaded: $fileUrl, Type: $messageType");
    }

    // 2️⃣ Guard: if file failed to upload
    if (pickedFile.value != null && (fileUrl == null || fileUrl.isEmpty)) {
      MyUtils.showToast(message: "File upload failed, please retry.");
      return;
    }

    String getCurrentTime() {
      final now = DateTime.now().toUtc();
      return DateFormat("yyyy-MM-dd'T'HH:mm:ss'.000Z'").format(now);
    }

    String currentTime = getCurrentTime();
    int rgbValue = colorSTu.value & 0xFFFFFF;
    var mobileNo = await SecureStorage().readSecureData("mobile_no");

    Map<String, dynamic> data = {
      "msg_id": int.parse(msgId),
      "chat_type": chatType,
      "link": fileUrl, // Use the uploaded file URL here
      "msg_type": messageType, // Use the file type as message type
      "sender_id": senderId,
      "sender_detail": jsonEncode({"student_name": studentName, "student_number": int.parse(studentNumber.toString()), "color": rgbValue.toString()}),
      "mobile_no": mobileNo,
      "receiver_id": null,
      "group_id": int.parse(msgId),
      "message": texController.text.trim(),
      "sent_at": currentTime,
      "chat_id": 0
    };

    // ✅ Step 1: Emit via socket so other mobiles see it instantly
    SocketService.socket.emit('send_message', data);
    sendMessage(fileUrl, messageType);

    Map<String, dynamic> senderDetail = jsonDecode(data["sender_detail"]);

    getData.add(GetData(
      msg_id: data["msg_id"],
      chat_type: data["chat_type"],
      link: data["link"],
      msg_type: data["msg_type"],
      sender_id: data["sender_id"],
      senderDetails: SenderDetails(
        student_name: senderDetail["student_name"],
        student_number: int.parse(senderDetail["student_number"].toString()),
        color: senderDetail["color"],
      ),
      mobile_no: data["mobile_no"],
      receiver_id: data["receiver_id"],
      group_id: data["msg_id"],
      message: data["message"],
      sent_at: data["sent_at"],
      chat_msg_id: data["msg_id"],
    ));

    // SocketService.socket.emit('send_message', data);


    clearPickedFile();
    scrollToBottomOnNewMessage();
    update();
    print("Message added locally and sent via socket");
  }


  Future<void> GetMessages() async {
    final client = ApiClient();
    var loginToken = await SecureStorage().readSecureData("token");

    try {
      final GetMessageResponse response = await client.getGroupChatMessage(
        int.parse(msgId),
        "Bearer $loginToken",
      );

      if (response.status == true) {
        getData.clear();

        if (response.data != null) {
          for (var newMessage in response.data!) {
            // ✅ Parse sender_detail manually if senderDetails is null
            if (newMessage.senderDetails == null && newMessage.sender_detail != null) {
              try {
                final parsedDetail = jsonDecode(newMessage.sender_detail!);
                newMessage.senderDetails = SenderDetails.fromJson(parsedDetail);
              } catch (e) {
                print("⚠️ Failed to decode sender_detail: $e");
              }
            }

            // Avoid duplicate messages
            bool isMessageNew = getData.every(
                  (existingMessage) => existingMessage.chat_msg_id != newMessage.chat_msg_id,
            );

            if (isMessageNew) {
              getData.add(newMessage);
            }
          }
        }

        // Update available fiveMember list
        fiveMember.value = response.five_numbers_Details ?? [];

        // Scroll to bottom after loading
        update();

        // ✅ After all messages are loaded, wait for UI to render, then scroll
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Future.delayed(const Duration(milliseconds: 400), () {
            if (scrollController.hasClients) {
              scrollController.animateTo(
                scrollController.position.maxScrollExtent,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
              );
            }
          });
        });

        // Scroll only once on first load
        if (hasLoad.value == false) {
          hasLoad.value = true;
        }
      } else {
        fiveMember.value = response.five_numbers_Details ?? [];
        print("Failed to fetch messages. Status: ${response.status}");
      }
    } catch (e) {
      print("❌ Error fetching group chat messages: $e");
    }
    update();
  }


  // Future<void> openDocInGoogleDocs(String fileUrl) async {
  //   // final url = Uri.parse('https://docs.google.com/gview?url=$fileUrl&embedded=true');
  //   final url = Uri.parse(fileUrl);
  //   if (await canLaunchUrl(url)) {
  //     await launchUrl(url, mode: LaunchMode.externalApplication);
  //   } else {
  //     debugPrint('Could not open the document in Google Docs');
  //   }
  // }

  Future<void> openDocInGoogleDocs(String fileUrl) async {
    if (fileUrl.isEmpty) return;

    final lower = fileUrl.toLowerCase();
    String finalUrl = fileUrl;

    // 🔹 Check file type and choose appropriate viewer
    if (lower.endsWith(".pdf") ||
        lower.endsWith(".doc") ||
        lower.endsWith(".docx") ||
        lower.endsWith(".xls") ||
        lower.endsWith(".xlsx") ||
        lower.endsWith(".ppt") ||
        lower.endsWith(".pptx")) {
      finalUrl = 'https://docs.google.com/gview?url=$fileUrl&embedded=true';
    } else if (lower.endsWith(".jpg") ||
        lower.endsWith(".jpeg") ||
        lower.endsWith(".png") ||
        lower.endsWith(".gif") ||
        lower.endsWith(".bmp") ||
        lower.endsWith(".webp") ||
        lower.endsWith(".mp4") ||
        lower.endsWith(".mov") ||
        lower.endsWith(".mkv") ||
        lower.endsWith(".avi")) {
      // open directly in browser
      finalUrl = fileUrl;
    }

    print("Opening file in viewer: $finalUrl");

    final uri = Uri.parse(finalUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('❌ Could not launch file URL: $finalUrl');
    }
  }


  Future<void> requestPermission() async {
    // Request storage permission for Android
    if (await Permission.storage.isGranted) {
      // Permission already granted
      print("Storage permission granted");
    } else {
      // Request permission
      await Permission.storage.request();
    }
  }

  Future<void> downloadAndSaveFile(
      String fileUrl,
      String fileName,
      ) async {
    await requestPermission();

    try {
      final response = await http.get(Uri.parse(fileUrl));

      if (response.statusCode == 200) {
        final path = await ExternalPath.getExternalStoragePublicDirectory(ExternalPath.DIRECTORY_DOWNLOAD);
        final filePath = '$path/$fileName';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        print("File saved at: $filePath");

        MyUtils.showToast(message: "Downloaded");
      } else {
        print("Failed to download file: ${response.statusCode}");
      }
    } catch (e) {
      print("Error downloading file: $e");
      MyUtils.showToast(message: "Download failed!");
    }
  }

// Function to download the file
  void downloadFile(String fileUrl, String fileName) async {
    await downloadAndSaveFile(fileUrl, fileName);
  }
}

class SocketService {
  static late IO.Socket socket;
  String connectionStatus = "Disconnected";

  // Initialize the socket
  void connect() {
    socket = IO.io('https://apps.actindore.com', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.on('connect', (_) => _onConnect());
    socket.on('disconnect', (_) => _onDisconnect());
    socket.on('message', (data) => _onMessageReceived(data));
    socket.connect();
  }

  void _onConnect() {
    connectionStatus = "Connected";
    print('Connected to server');
  }

  void _onDisconnect() {
    connectionStatus = "Disconnected";
    print('Disconnected from server');
  }

  void _onMessageReceived(dynamic data) {
    print('Received message: $data');
  }

  void disconnect() {
    socket.disconnect();
  }
}