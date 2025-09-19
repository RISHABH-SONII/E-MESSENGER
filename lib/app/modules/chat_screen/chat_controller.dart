import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:e_messenger/app/networking/api_client.dart';
import 'package:e_messenger/app/response_model/get_individual_message_response/get_individual_message_response.dart';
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
          sender: Sender(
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
          receiver: data["receiver"],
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
    // Only scroll when the list is not empty
    if (getData.isNotEmpty && scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), () {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      });
    }
  }

  void scrollToBottomOnOpen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
        );
      }
    });
  }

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
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.isNotEmpty) {
      // Store the picked file as a File
      pickedFile.value = File(result.files.single.path ?? '');

      // Get the picked file's name
      pickedFileName.value = result.files.single.name;

      // Get the file extension
      String fileExtension = result.files.single.extension ?? '';

      // Set pickedFileType based on the file extension
      if (fileExtension == 'pdf') {
        pickedFileType.value = 'pdf'; // Set file type to 'pdf'
      } else if (fileExtension == 'doc') {
        pickedFileType.value = 'doc'; // Set file type to 'doc'
      } else if (fileExtension == 'docx') {
        pickedFileType.value = 'docx'; // Set file type to 'docx'
      } else {
        pickedFileType.value = 'unknown'; // Fallback if an unsupported file type is selected
      }

      print("Document selected: ${pickedFileName.value}, Type: ${pickedFileType.value}");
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
      if (pickedFileType.value == "image") {
        print("Inside try if pickedFile is image ====>${pickedFileType.value}");

        // Upload image
        response = await client.addImageApi(pickedFile.value!);
      } else if (pickedFileType.value == "pdf" || pickedFileType.value == "doc" || pickedFileType.value == "docx") {
        print("Inside try if pickedFile is document ====>${pickedFileType.value}");
        msgType.value = pickedFileType.value;
        print("Type2===>${msgType.value}");
        response = await client.addDoc$PdfApi(pickedFile.value!);
      }

      if (response != null && response.status == "success") {
        final fileUrl = response.url.toString();
        //    clearPickedFile(); // Clear the picked file after sending
        return fileUrl; // Return the file URL
      } else {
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

    if (pickedFileType.value == 'pdf') {
      print("Sending PDF file: ${pickedFileName.value}");
      messageType = 'PDF';

      await sendMessageWithType(fileUrl, messageType);
    } else if (pickedFileType.value == 'doc') {
      print("Sending DOC file: ${pickedFileName.value}");
      messageType = "DOC";
      await sendMessageWithType(fileUrl, messageType);
    } else if (pickedFileType.value == 'docx') {
      print("Sending DOCX file: ${pickedFileName.value}");
      messageType = "DOCX";
      await sendMessageWithType(fileUrl, messageType);
    } else if (pickedFileType.value == "image") {
      print("Sending Image file type: ${pickedFileName.value}");
      messageType = "IMAGE";
      await sendMessageWithType(fileUrl, messageType);
    } else if (pickedFile.value == null || pickedFileType.value == "unknown") {
      await sendMessageWithType(fileUrl, messageType);
    }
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

  Future<void> sendMessageSocket() async {
    String? fileUrl;
    String messageType = "TEXT";

    if (pickedFile.value != null) {
      fileUrl = await uploadFile();
      messageType = pickedFileType.value.toUpperCase(); // Ensure type consistency (e.g., PDF, DOCX)
      print("File Uploaded: $fileUrl, Type: $messageType");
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

    // Emit message to socket server
    SocketService.socket.emit('send_message', data);
    print("Sending Data via Socket: $data");
    sendMessage(fileUrl, messageType);
    // Decode sender details for local UI update
    Map<String, dynamic> senderDetail = jsonDecode(data["sender_detail"]);

    getData.add(GetData(
      msg_id: data["msg_id"],
      chat_type: data["chat_type"],
      link: data["link"],
      msg_type: data["msg_type"],
      sender_id: data["sender_id"],
      sender: Sender(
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

    print("Student Number: ${senderDetail["student_number"]}");

    // Clear text and file after sending
    //texController.clear();
    clearPickedFile();
    update();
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
        // Add only new messages to the existing list based on sent_at timestamp
        if (response.data != null) {
          for (var newMessage in response.data!) {
            bool isMessageNew = getData.every((existingMessage) => existingMessage.sent_at != newMessage.sent_at);
            if (isMessageNew) {
              getData.add(newMessage);
            }
          }
        }
        // Update avaible fiveMember list
        fiveMember.value = response.five_numbers_Details ?? [];

        /// for scroll dwon
        if (response.message!.isNotEmpty) {
          // Scroll to the bottom when messages are loaded
          scrollToBottomOnOpen();
        }

        /// for scroll dwon to last msg when u msg
        if (hasLoad.value == false) {
          if (scrollController.hasClients) {
            scrollController.jumpTo(scrollController.position.maxScrollExtent);
            hasLoad.value = true;
          }
        }
      } else {
        fiveMember.value = response.five_numbers_Details ?? [];
        print("Failed to fetch messages. Status: ${response.status}");
      }
      update();
    } catch (e) {
      print("Error fetching group chat messages: $e");
      update();
    }
    update();
  }

  void openDocInGoogleDocs(String fileUrl) async {
    // Build the URL to open in Google Docs viewer
    final googleDocsUrl = 'https://docs.google.com/gview?url=$fileUrl&embedded=true';

    // Check if the URL can be launched
    if (await canLaunch(googleDocsUrl)) {
      await launch(googleDocsUrl); // Open the URL in a browser or webview
    } else {
      print('Could not open the document in Google Docs');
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
    socket = IO.io('http://206.189.130.102:3550', <String, dynamic>{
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
