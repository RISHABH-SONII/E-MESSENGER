// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'dart:math';
//
// import 'package:e_messenger/app/networking/api_client.dart';
// import 'package:external_path/external_path.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:socket_io_client/socket_io_client.dart' as IO;
// import 'package:url_launcher/url_launcher.dart';
//
// import '../../../secure_storage.dart';
// import '../../response_model/add_image_response/add_image_response.dart';
// import '../../response_model/get_individual_message_response/get_individual_message_response.dart';
// import '../../response_model/inbox_homeSc_response/inbox_home_response.dart';
// import '../../utils/validation_utils.dart';
//
// class IndividualChatController extends GetxController {
//   final ImagePicker picker = ImagePicker(); // ImagePicker instance
//   RxList<GetIndividualMessageResponse> messageList = <GetIndividualMessageResponse>[].obs;
//   RxList<GetIndiMessages> getData = <GetIndiMessages>[].obs;
//   RxList<GroupMember> groupMemeber = <GroupMember>[].obs;
//   RxList<FiveNumbersDetailsIndi> fiveMemberIndivdualList = <FiveNumbersDetailsIndi>[].obs;
//   bool isAtSymbolDetected = false; // Track if @ symbol is detected
//
//   //RxList<FiveNumbersDetails> fiveMemberData = <FiveNumbersDetails>[].obs; // used just as grpup chat
//   RxList<FiveMobileNumber> fiveMemberlist = <FiveMobileNumber>[].obs; // Ensure to use FiveMobileNumber
//   SenderDetails? senderDetails;
//   // for scroll down
//   Timer? timer; // Timer instance for periodic API calls
//   late ScrollController scrollController = ScrollController();
//
//   String msgId = "";
//   String chatType = "";
//   String title = "";
//   int studentNumber = 0;
//   String studentName = "";
//   var senderId = 0;
//   var colorSTu;
//   List fiveMemberData = [];
//   Timer? debounce;
//   var isTextNotEmpty = false.obs; // for text controller
//   // Variables for picked file
//   Rx<File?> pickedFile = Rx<File?>(null); // Unified variable for file (image/document)
//   RxString pickedFileName = ''.obs;
//   RxString pickedFileType = ''.obs;
//   RxString msgType = ''.obs;
//   RxBool hasLoad = false.obs;
//   final SocketService socketService = SocketService();
//   TextEditingController texController = TextEditingController();
//   var isLoading = false.obs;
//   String selectedMsgId = "";
//   dynamic privateMessage = "";
//
//   //List<String> messages = [];
//   @override
//   void onInit() {
//     // Initialize variables from Get arguments
//     msgId = Get.arguments['msgId'];
//     chatType = Get.arguments['msgType'];
//     title = Get.arguments['title'];
//     senderId = Get.arguments['studentMainId'];
//     studentNumber = Get.arguments['studentNumber'];
//     studentName = Get.arguments['studentName'];
//     colorSTu = Get.arguments['idColor'];
//     fiveMemberlist.value = Get.arguments['fiveMember'];
//     GetMessages();
//     getData.listen((data) {
//       scrollToBottomOnNewMessage();
//     });
//     scrollController = ScrollController();
//     super.onInit();
//     socketService.connect(); // Connect to the socket server
//     texController.addListener(() {
//       isTextNotEmpty.value = texController.text.isNotEmpty;
//     });
//     String myStudentNumber = studentName.toString();
//     // Listen for incoming messages
//
//     SocketService.socket.on('receive_individual_message', (data) {
//       print("HEMANTY NEW:::::::: ${data}");
//       Map<String, dynamic> senderDetail = jsonDecode(data["sender_detail"]);
//       //int senderStudentNumber = int.tryParse(senderDetail["student_name"].toString()) ?? 0;
//       String studentName = senderDetail["student_name"];
//       if (studentName != myStudentNumber) {
//         getData.add(GetIndiMessages(
//           msg_id: data["msg_id"],
//           chat_type: data["chat_type"],
//           senderDetails: SenderDetails(
//             student_name: studentName,
//             student_number: senderDetail["student_number"],
//             color: senderDetail["color"],
//           ),
//           group_id: data["group_id"],
//           chat_msg_id: null,
//           link: data["link"],
//           message: data["message"],
//           mobile_no: data["mobile_no"],
//           msg_type: data["msg_type"],
//           sent_at: data["sent_at"].toString(),
//         ));
//         update();
//         GetMessages();
//         scrollToBottomOnOpen();
//         update();
//         print("New message added: ${data}");
//       } else {
//         print("Message from self ignored: ${studentName}");
//       }
//       print("newmessage---${data}");
//     });
//   }
//
//   void scrollToBottomOnNewMessage() {
//     // Only scroll when the list is not empty
//     if (getData.isNotEmpty && scrollController.hasClients) {
//       Future.delayed(const Duration(milliseconds: 100), () {
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 200),
//           curve: Curves.easeOut,
//         );
//       });
//     }
//   }
//
//   void scrollToBottomOnOpen() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (scrollController.hasClients) {
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 100),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel(); // Cancel timer if it exists
//     scrollController.dispose(); // Dispose scroll controller
//     socketService.disconnect(); // Disconnect when done
//     super.dispose();
//   }
//
//   void messageSendOnlyOnce(String msgId) {
//     print("Message id =====>${msgId}");
//     if (debounce?.isActive ?? false) {
//       debounce?.cancel();
//     }
//     debounce = Timer(const Duration(milliseconds: 300), () {
//       privateMessage = msgId;
//       print("Private msgId===>${privateMessage}");
//       sendMessageSocket();
//       isTextNotEmpty.value = false;
//       //sendMessage();
//     });
//   }
//
//   void startMessagePolling() {
//     timer = Timer.periodic(Duration(seconds: 2), (timer) {
//       GetMessages(); // Call the GetMessages function every 2 seconds
//     });
//   }
//
//   // Function to pick image from camera
//   Future<void> pickImageFromCamera() async {
//     final XFile? image = await picker.pickImage(source: ImageSource.camera);
//     if (image != null) {
//       pickedFile.value = File(image.path); // Store as File
//       pickedFileName.value = image.name;
//       pickedFileType.value = "image"; // Set the file type as image
//       print("Image selected from camera: ${image.path}");
//     }
//   }
//
//   // Function to pick image from gallery
//   Future<void> pickImageFromGallery() async {
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       pickedFile.value = File(image.path); // Store as File
//       pickedFileName.value = image.name;
//       pickedFileType.value = "image"; // Set the file type as image
//       print("Image selected from gallery: ${image.path}");
//     }
//   }
//
//   @override
//   void onClose() {
//     // Cancel the timer when the controller is disposed
//     timer?.cancel();
//     super.onClose();
//   }
//
//   Color getRandomColor() {
//     final Random random = Random();
//     return Color.fromARGB(
//       255,
//       random.nextInt(256),
//       random.nextInt(256),
//       random.nextInt(256),
//     );
//   }
//   // Function to pick a document
//
//   Future<void> pickDocument() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf', 'doc', 'docx'],
//     );
//
//     if (result != null && result.files.isNotEmpty) {
//       // Store the picked file as a File
//       pickedFile.value = File(result.files.single.path ?? '');
//
//       // Get the picked file's name
//       pickedFileName.value = result.files.single.name;
//
//       // Get the file extension
//       String fileExtension = result.files.single.extension ?? '';
//
//       // Set pickedFileType based on the file extension
//       if (fileExtension == 'pdf') {
//         pickedFileType.value = 'pdf'; // Set file type to 'pdf'
//       } else if (fileExtension == 'doc') {
//         pickedFileType.value = 'doc'; // Set file type to 'doc'
//       } else if (fileExtension == 'docx') {
//         pickedFileType.value = 'docx'; // Set file type to 'docx'
//       } else {
//         pickedFileType.value = 'unknown'; // Fallback if an unsupported file type is selected
//       }
//
//       print("Document selected: ${pickedFileName.value}, Type: ${pickedFileType.value}");
//     }
//   }
//
//   // Function to clear the picked file
//   void clearPickedFile() {
//     pickedFile.value = null;
//     pickedFileName.value = '';
//     pickedFileType.value = '';
//   }
//
// // send message api
//   Future<void> sendMessage(String? fileUrl) async {
//     //String? fileUrl; // Variable to store the file URL
//     String msgType = "TEXT"; // Default to text if no file is picked
//
//     if (fileUrl != null) {
//       // fileUrl = await uploadFile(); // Upload file first, get the URL
//       msgType = pickedFileType.value.toUpperCase(); // Ensure type consistency (e.g., PDF, DOCX)
//       print("File Uploaded in api: $fileUrl, Type: $msgType");
//       print("FileUrl====>${fileUrl}");
//     }
//     print("pickedFileType before sending message: ${pickedFileType.value}");
//
//     if (pickedFileType.value == 'pdf') {
//       print("Sending PDF file: ${pickedFileName.value}");
//       msgType = 'PDF';
//
//       await sendMessageWithType(fileUrl, msgType);
//     } else if (pickedFileType.value == 'doc') {
//       print("Sending DOC file: ${pickedFileName.value}");
//       msgType = "DOC";
//       await sendMessageWithType(fileUrl, msgType);
//     } else if (pickedFileType.value == 'docx') {
//       print("Sending DOCX file: ${pickedFileName.value}");
//       msgType = "DOCX";
//       await sendMessageWithType(fileUrl, msgType);
//     } else if (pickedFileType.value == "image") {
//       print("Sending Image file type: ${pickedFileName.value}");
//       msgType = "IMAGE";
//       await sendMessageWithType(fileUrl, msgType);
//     } else if (pickedFile.value == null || pickedFileType.value == "unknown") {
//       await sendMessageWithType(fileUrl, msgType);
//     }
//   }
//
// // send message api
//   Future<void> sendMessageWithType(String? fileUrl, String fileType) async {
//     final client = ApiClient();
//     var loginToken = await SecureStorage().readSecureData("token");
//     var mobileNo = await SecureStorage().readSecureData("mobile_no");
//
//     print("pickedFileType inside sendMessageWithType: ${pickedFileType.value}");
//
//     String msgType = fileType != null ? fileType : "TEXT";
//     String currentTime = DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now());
//     List<Map<String, dynamic>> formattedReceiverNumbers = fiveMemberlist.map((member) {
//       return {
//         "student_main_id": member.student_main_id,
//         "mobilenumber": member.mobile_no,
//       };
//     }).toList();
//     Map<String, dynamic> data = {"msg_id": msgId, "sender_id": senderId, "sender_detail": "{\"student_name\":\"$studentName\",\"student_number\":\"$studentNumber\", \"color\":\"$colorSTu\" }", "msg_type": msgType, "chat_type": chatType, "group_id": msgId, "mobile_no": mobileNo, "link": fileUrl, "private_message": privateMessage, "receiverMobileNumbers": formattedReceiverNumbers, "message": texController.text.trim(), "send_at": currentTime, "chat_id": null};
//
//     print("messageApiIndi---${data}");
//     try {
//       final response = await client.sendIndiviMsg(
//         data,
//         "Bearer $loginToken",
//       );
//
//       if (response.status == true) {
//         texController.clear();
//         selectedMsgId = "";
//         privateMessage = "";
//         clearPickedFile();
//         // Clear text controller after sending
//         // await GetMessages(); // Refresh the chat after sending
//       } else {
//         print("Failed to send message: ${response?.message ?? 'No response'}");
//       }
//     } catch (e, stacktrace) {
//       print("Error sending message: $e, $stacktrace");
//     }
//   }
//
//   Future<String?> uploadFile() async {
//     AddImageResponse? response;
//     final client = ApiClient();
//     var loginToken = await SecureStorage().readSecureData("token");
//
//     try {
//       isLoading.value = true;
//       if (pickedFileType.value == "image") {
//         print("Inside try if pickedFile is image ====>${pickedFileType.value}");
//
//         // Upload image
//         response = await client.addImageApi(pickedFile.value!);
//       } else if (pickedFileType.value == "pdf" || pickedFileType.value == "doc" || pickedFileType.value == "docx") {
//         print("Inside try if pickedFile is document ====>${pickedFileType.value}");
//         msgType.value = pickedFileType.value;
//         print("Type2===>${msgType.value}");
//         response = await client.addDoc$PdfApi(pickedFile.value!);
//       }
//       print("Failed to upload file. Response: ${response?.status ?? 'No response'}");
//       if (response != null && response.status == "success") {
//         final fileUrl = response.url.toString();
//         print("Failed to upload file. Response: ${response?.message ?? 'No response'}");
//         return fileUrl; // Return the file URL
//       } else {
//         print("Failed to upload file. Response: ${response?.message ?? 'No response'}");
//         return null; // Return null if upload failed
//       }
//     } catch (e) {
//       print("Exception while uploading file: $e");
//       return null; // Return null on exception
//     } finally {
//       isLoading.value = false; // Stop loading
//     }
//   }
//
//   // socket send
//   Future<void> sendMessageSocket() async {
//     String? fileUrl;
//     String messageType = "TEXT";
//
//     if (pickedFile.value != null) {
//       fileUrl = await uploadFile();
//       messageType = pickedFileType.value.toUpperCase(); // Ensure type consistency (e.g., PDF, DOCX)
//       print("File Uploaded: $fileUrl, Type: $messageType");
//     }
//
//     String getCurrentTime() {
//       final now = DateTime.now().toUtc();
//       return DateFormat("yyyy-MM-dd'T'HH:mm:ss'.000Z'").format(now);
//     }
//
//     String currentTime = getCurrentTime();
//     int rgbValue = colorSTu.value & 0xFFFFFF;
//     var mobileNo = await SecureStorage().readSecureData("mobile_no");
//     if (privateMessage == "") {
//       privateMessage = null;
//     }
//     Map<String, dynamic> data = {
//       "msg_id": int.parse(msgId),
//       "chat_type": chatType,
//       "link": fileUrl, // Use the uploaded file URL here
//       "msg_type": messageType,
//       "private_message": privateMessage, // Use the file type as message type
//       "sender_id": senderId,
//       "sender_detail": jsonEncode({"student_name": studentName, "student_number": int.parse(studentNumber.toString()), "color": rgbValue.toString()}),
//       "mobile_no": mobileNo,
//       "receiver_id": null,
//       "group_id": int.parse(msgId),
//       "message": texController.text.trim(),
//       "sent_at": currentTime,
//       "chat_id": 0
//     };
//
//     // Emit message to socket server
//     SocketService.socket.emit('send_individual_message', data);
//     print("Sending Data via Socket: $data");
//     sendMessage(fileUrl);
//     // Decode sender details for local UI update
//     Map<String, dynamic> senderDetailIndi = jsonDecode(data["sender_detail"]);
//
//     getData.add(GetIndiMessages(
//       msg_id: data["msg_id"],
//       chat_type: data["chat_type"],
//       link: data["link"],
//       msg_type: data["msg_type"],
//       sender_id: data["sender_id"],
//       senderDetails: SenderDetails(
//         student_name: senderDetailIndi["student_name"],
//         student_number: int.parse(senderDetailIndi["student_number"].toString()),
//         color: senderDetailIndi["color"],
//       ),
//       mobile_no: data["mobile_no"],
//       receiver_id: data["receiver_id"],
//       group_id: data["msg_id"],
//       message: data["message"],
//       sent_at: data["sent_at"],
//       chat_msg_id: data["msg_id"],
//     ));
//     print("Student Number: ${data["senderDetails"]}");
//
//     // Clear text and file after sending
//     //texController.clear();
//     clearPickedFile();
//     update();
//   }
//
//   //get message chat api
//   Future<void> GetMessages() async {
//     final client = ApiClient();
//     var loginToken = await SecureStorage().readSecureData("token");
//     try {
//       final GetIndividualMessageResponse response = await client.getIndividualChatMessages(
//         int.parse(msgId),
//         senderId, // Pass the studentMainId (which is senderId here)
//         "Bearer $loginToken",
//       );
//
//       if (response.status == true) {
//         getData.value = response.messages ?? [];
//         // avaible teacher list
//         fiveMemberIndivdualList.value = response.five_numbers_Details ?? [];
//         groupMemeber.value = response.groupMember ?? [];
//         print("Group Member ====> ${groupMemeber.value}");
//
//         /// for scroll dwon
//         if (response.messages!.isNotEmpty) {
//           // Scroll to the bottom when messages are loaded
//           scrollToBottomOnOpen();
//         }
//
//         /// for scroll dwon to last msg when u msg
//         if (hasLoad.value == false) {
//           if (scrollController.hasClients) {
//             scrollController.jumpTo(scrollController.position.maxScrollExtent);
//             hasLoad.value = true;
//           }
//         }
//       } else {
//         fiveMemberIndivdualList.value = response.five_numbers_Details ?? [];
//         print("Failed to fetch messages. Status: ${response.status}");
//       }
//     } catch (e) {
//       print("Error fetching group chat messages: $e");
//     }
//   }
//
//   void openDocInGoogleDocs(String fileUrl) async {
//     // Build the URL to open in Google Docs viewer
//     final googleDocsUrl = 'https://docs.google.com/gview?url=$fileUrl&embedded=true';
//
//     // Check if the URL can be launched
//     if (await canLaunch(googleDocsUrl)) {
//       await launch(googleDocsUrl); // Open the URL in a browser or webview
//     } else {
//       print('Could not open the document in Google Docs');
//     }
//   }
//
//   Future<void> requestPermission() async {
//     // Request storage permission for Android
//     if (await Permission.storage.isGranted) {
//       // Permission already granted
//       print("Storage permission granted");
//     } else {
//       // Request permission
//       await Permission.storage.request();
//     }
//   }
//
//   Future<void> downloadAndSaveFile(
//     String fileUrl,
//     String fileName,
//   ) async {
//     await requestPermission();
//
//     try {
//       final response = await http.get(Uri.parse(fileUrl));
//
//       if (response.statusCode == 200) {
//         final path = await ExternalPath.getExternalStoragePublicDirectory(ExternalPath.DIRECTORY_DOWNLOAD);
//         final filePath = '$path/$fileName';
//         final file = File(filePath);
//         await file.writeAsBytes(response.bodyBytes);
//         print("File saved at: $filePath");
//
//         MyUtils.showToast(message: "Downloaded");
//       } else {
//         print("Failed to download file: ${response.statusCode}");
//       }
//     } catch (e) {
//       print("Error downloading file: $e");
//       MyUtils.showToast(message: "Download failed!");
//     }
//   }
//
// // Function to download the file
//   void downloadFile(String fileUrl, String fileName) async {
//     await downloadAndSaveFile(fileUrl, fileName);
//   }
// }
//
// class SocketService {
//   static late IO.Socket socket;
//   String connectionStatus = "Disconnected";
//
//   // Initialize the socket
//   void connect() {
//     socket = IO.io('http://206.189.130.102:3550', <String, dynamic>{
//       'transports': ['websocket'],
//       'autoConnect': false,
//     });
//
//     socket.on('connect', (_) => _onConnect());
//     socket.on('disconnect', (_) => _onDisconnect());
//     socket.on('message', (data) => _onMessageReceived(data));
//     socket.connect();
//   }
//
//   void _onConnect() {
//     connectionStatus = "Connected";
//     print('Connected to server');
//   }
//
//   void _onDisconnect() {
//     connectionStatus = "Disconnected";
//     print('Disconnected from server');
//   }
//
//   void _onMessageReceived(dynamic data) {
//     print('Received message: $data');
//   }
//
//   void disconnect() {
//     socket.disconnect();
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:e_messenger/app/networking/api_client.dart';
import 'package:external_path/external_path.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:url_launcher/url_launcher.dart';

import '../../../secure_storage.dart';
import '../../response_model/add_image_response/add_image_response.dart';
import '../../response_model/get_individual_message_response/get_individual_message_response.dart';
import '../../response_model/inbox_homeSc_response/inbox_home_response.dart';
import '../../utils/validation_utils.dart';

class IndividualChatController extends GetxController {
  // ====== Config ======
  // static const String socketUrl = 'http://206.189.130.102:3550';
  static const String socketUrl = 'https://apps.actindore.com';

  // ====== Dependencies / State ======
  final ImagePicker picker = ImagePicker();
  final SocketService socketService = SocketService(socketUrl);
  final TextEditingController texController = TextEditingController();

  // Arguments
  late String msgId; // group/thread id
  late String chatType; // "INDIVIDUALCHAT"
  late String title;
  late int studentNumber; // current user student_number
  late String studentName; // current user name
  late int senderId; // current user student_main_id
  late String role; // "teacher" | "student" (defaults to student)
  dynamic colorSTu; // normalized to HEX when used

  // Members for targeting & routing
  RxList<FiveMobileNumber> fiveMemberlist =
      <FiveMobileNumber>[].obs; // for receiverMobileNumbers
  RxList<GroupMember> groupMemeber = <GroupMember>[].obs; // for @ mentions
  RxList<FiveNumbersDetailsIndi> fiveMemberIndivdualList = <FiveNumbersDetailsIndi>[].obs;

  // Messages
  RxList<GetIndiMessages> getData = <GetIndiMessages>[].obs;

  // UI state
  final isTextNotEmpty = false.obs;
  final isLoadingUpload = false.obs;
  final isSending = false.obs;
  final hasLoad = false.obs;

  // File picking state
  final Rx<File?> pickedFile = Rx<File?>(null);
  final RxString pickedFileName = ''.obs;
  final RxString pickedFileType = ''.obs; // "image" | "pdf" | "doc" | "docx" | ""

  // Mention / private routing
  String selectedMsgId = ""; // selected student_main_id as string (for teacher private)
  bool isAtSymbolDetected = false;

  // Scroll
  late ScrollController scrollController;
  Timer? _debounce;

  // Who are teachers in this chat (main_ids). Filled in GetMessages()
  final RxSet<int> teacherIds = <int>{}.obs;

// Quick checks
  bool _isTeacher(int id) => teacherIds.contains(id);
  int? _asInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    return int.tryParse(v.toString());
  }

  @override
  void onInit() {
    super.onInit();

    // ====== Read args ======
    msgId = Get.arguments['msgId'].toString();
    chatType = Get.arguments['msgType']?.toString() ?? "INDIVIDUALCHAT";
    title = Get.arguments['title']?.toString() ?? '';
    senderId = Get.arguments['studentNumber'] as int;
    studentNumber = Get.arguments['studentNumber'] as int;
    studentName = Get.arguments['studentName']?.toString() ?? '';
    colorSTu = Get.arguments['idColor'];
    fiveMemberlist.value =
        (Get.arguments['fiveMember'] as List<dynamic>).cast<FiveMobileNumber>();
    role =
        (Get.arguments['role']?.toString() ?? 'student').toLowerCase(); // default student
    print("Role : $role");
    print("senderId : $senderId");
    scrollController = ScrollController();

    // Input watcher for send button enable & mention clearing
    texController.addListener(() {
      isTextNotEmpty.value = texController.text.trim().isNotEmpty;
      if (!texController.text.contains('@') && selectedMsgId.isNotEmpty) {
        selectedMsgId = "";
      }
    });

    // Initial messages
    GetMessages();

    // Auto-scroll when messages change
    getData.listen((_) => _scrollToBottomDelay());

    // Socket connect & listeners
    socketService.connect();
    _bindSocketListeners();
  }

  /// Apply your visibility rules on *incoming* messages.
  /// Returns true iff the current user should see the message.
  bool _shouldRenderIncoming(Map<String, dynamic> data) {
    final int me = senderId;
    final bool iAmTeacher = _isTeacher(me);

    final int sender = _asInt(data['sender_id']) ?? -1;
    final bool senderIsTeacher = _isTeacher(sender);

    // Sender always sees their own messages (avoid duplicate via 'isSelf' in the handler)
    final int? privateTo = _asInt(data['private_message']); // may be null / string / int

    if (privateTo != null) {
      // Private message
      if (senderIsTeacher) {
        // Teacher -> Student (via @student) should be visible ONLY to that student + the sender
        return me == sender || me == privateTo;
      } else {
        // (Edge) Student private — if it ever happens, show to teachers + sender
        return iAmTeacher || me == sender;
      }
    } else {
      // Public message
      if (senderIsTeacher) {
        // Teacher public -> visible to ALL students (and the sender teacher).
        // If you want other teachers to see too, change the condition to "true".
        return !iAmTeacher || me == sender;
      } else {
        // Student public -> visible ONLY to teachers and the sender (not other students)
        return iAmTeacher || me == sender;
      }
    }
  }

  void _bindSocketListeners() {
    // Remove any previous listener to avoid duplicates when screen rebuilds
    SocketService.socket.off('receive_individual_message');

    // Receive individual message from others
    // SocketService.socket.on('receive_individual_message', (data) {
    //   try {
    //     final senderDetail = jsonDecode(data["sender_detail"] ?? "{}") as Map<String, dynamic>;
    //     final incomingName = (senderDetail["student_name"] ?? "").toString();
    //
    //     // If message is from me, skip (we already append locally)
    //     if (incomingName == studentName) return;
    //
    //     getData.add(GetIndiMessages(
    //       msg_id: data["msg_id"],
    //       chat_type: data["chat_type"],
    //       senderDetails: SenderDetails(
    //         student_name: incomingName,
    //         student_number: senderDetail["student_number"],
    //         color: senderDetail["color"], // keep HEX string
    //         student_main_id: senderDetail["student_main_id"],
    //       ),
    //       group_id: data["group_id"],
    //       chat_msg_id: null,
    //       link: data["link"] ?? "",
    //       message: (data["message"] ?? "").toString(),
    //       mobile_no: data["mobile_no"],
    //       msg_type: (data["msg_type"] ?? "TEXT").toString(),
    //       sent_at: (data["sent_at"] ?? DateTime.now().toUtc().toIso8601String()).toString(),
    //     ));
    //     update();
    //     _scrollToBottomDelay();
    //   } catch (e) {
    //     debugPrint("Socket parse error: $e");
    //   }
    // });
    SocketService.socket.on('receive_individual_message', (raw) {
      // Normalize payload
      final Map<String, dynamic> data =
          (raw is Map<String, dynamic>) ? raw : Map<String, dynamic>.from(raw as dynamic);

      final int incomingSenderId = _asInt(data['sender_id']) ?? -1;
      final bool isSelf = incomingSenderId == senderId;

      // Ignore messages I shouldn't see (except my own)
      if (!isSelf && !_shouldRenderIncoming(data)) {
        return;
      }

      // Parse sender_detail safely (server sends a stringified JSON)
      Map<String, dynamic> senderDetail = {};
      try {
        final sd = data['sender_detail'];
        senderDetail = (sd is Map<String, dynamic>)
            ? sd
            : jsonDecode(sd?.toString() ?? '{}') as Map<String, dynamic>;
      } catch (_) {
        senderDetail = {};
      }

      // Add to UI
      getData.add(GetIndiMessages(
        msg_id: data["msg_id"],
        chat_type: data["chat_type"],
        sender_id: incomingSenderId,
        senderDetails: SenderDetails(
          student_name: senderDetail["student_name"]?.toString() ?? 'Unknown',
          student_number: _asInt(senderDetail["student_number"]) ?? 0,
          color: senderDetail["color"]?.toString(),
        ),
        group_id: data["group_id"],
        chat_msg_id: _asInt(data["chat_msg_id"]),
        link: data["link"]?.toString(),
        message: data["message"]?.toString(),
        mobile_no: data["mobile_no"]?.toString(),
        msg_type: data["msg_type"]?.toString(),
        sent_at: data["sent_at"]?.toString(),
        receiver_id: null,
      ));

      // RxList.add is enough to refresh Obx; no need for update()
      _scrollToBottomDelay();
    });
  }

  @override
  void onClose() {
    _debounce?.cancel();
    scrollController.dispose();
    socketService.disconnect();
    SocketService.socket.off('receive_individual_message');
    super.onClose();
  }

  // ========= UI Helpers =========
  void _scrollToBottomNow() {
    if (!scrollController.hasClients) return;
    scrollController.jumpTo(scrollController.position.maxScrollExtent);
  }

  // void _scrollToBottomDelay() {
  //   if (!scrollController.hasClients) return;
  //   Future.delayed(const Duration(milliseconds: 120), () {
  //     if (scrollController.hasClients) {
  //       scrollController.animateTo(
  //         scrollController.position.maxScrollExtent,
  //         duration: const Duration(milliseconds: 200),
  //         curve: Curves.easeOut,
  //       );
  //     }
  //   });
  // }

  void _scrollToBottomDelay({int retries = 10}) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Wait until the ListView is actually attached to the ScrollController
      if (!scrollController.hasClients) {
        if (retries > 0) {
          Future.delayed(const Duration(milliseconds: 60), () {
            _scrollToBottomDelay(retries: retries - 1);
          });
        }
        return;
      }

      // Give the ListView a tick to compute its maxScrollExtent after data set
      await Future.delayed(const Duration(milliseconds: 20));

      // Snap to bottom first to guarantee position…
      scrollController.jumpTo(scrollController.position.maxScrollExtent);

      // …then do a light animate so it feels natural
      await Future.delayed(const Duration(milliseconds: 20));
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Color getRandomColor() {
    final r = Random();
    return Color.fromARGB(255, r.nextInt(256), r.nextInt(256), r.nextInt(256));
  }

  String _ensureHex(dynamic c) {
    // Normalizes to "#RRGGBB"
    if (c is String && c.startsWith('#') && (c.length == 7)) return c.toUpperCase();
    if (c is Color) {
      final v = c.value.toRadixString(16).padLeft(8, '0'); // AARRGGBB
      return "#${v.substring(2).toUpperCase()}";
    }
    if (c is int) {
      return "#${c.toRadixString(16).padLeft(6, '0').toUpperCase()}";
    }
    return "#49AEFF"; // default
  }

  // ========= Pickers =========
  Future<void> pickImageFromCamera() async {
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      pickedFile.value = File(image.path);
      pickedFileName.value = image.name;
      pickedFileType.value = "image";
    }
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      pickedFile.value = File(image.path);
      pickedFileName.value = image.name;
      pickedFileType.value = "image";
    }
  }

  Future<void> pickDocument() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (res != null && res.files.isNotEmpty) {
      pickedFile.value = File(res.files.single.path ?? '');
      pickedFileName.value = res.files.single.name;
      final ext = (res.files.single.extension ?? '').toLowerCase();
      if (ext == 'pdf')
        pickedFileType.value = 'pdf';
      else if (ext == 'doc')
        pickedFileType.value = 'doc';
      else if (ext == 'docx')
        pickedFileType.value = 'docx';
      else
        pickedFileType.value = '';
    }
  }

  void clearPickedFile() {
    pickedFile.value = null;
    pickedFileName.value = '';
    pickedFileType.value = '';
  }

  // ========= Downloads / Preview =========
  Future<void> requestPermission() async {
    if (!await Permission.storage.isGranted) {
      await Permission.storage.request();
    }
  }

  Future<void> downloadAndSaveFile(String fileUrl, String fileName) async {
    await requestPermission();
    try {
      final response = await http.get(Uri.parse(fileUrl));
      if (response.statusCode == 200) {
        final path = await ExternalPath.getExternalStoragePublicDirectory(
            ExternalPath.DIRECTORY_DOWNLOAD);
        final filePath = '$path/$fileName';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        MyUtils.showToast(message: "Downloaded");
      } else {
        MyUtils.showToast(message: "Download failed (${response.statusCode})");
      }
    } catch (e) {
      MyUtils.showToast(message: "Download failed!");
    }
  }

  void downloadFile(String fileUrl, String fileName) async {
    await downloadAndSaveFile(fileUrl, fileName);
  }

  Future<void> openDocInGoogleDocs(String fileUrl) async {
    final url = Uri.parse('https://docs.google.com/gview?url=$fileUrl&embedded=true');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not open the document in Google Docs');
    }
  }

  // ========= Upload =========
  Future<String?> _uploadPickedFile() async {
    if (pickedFile.value == null) return null;
    AddImageResponse? response;
    final client = ApiClient();
    isLoadingUpload.value = true;
    try {

      print("Uploading file: ${pickedFileName.value}");
      response = await client.uploadFileApi(pickedFile.value!);

      // if (pickedFileType.value == "image") {
      //   response = await client.addImageApi(pickedFile.value!);
      // } else if (pickedFileType.value == "pdf" ||
      //     pickedFileType.value == "doc" ||
      //     pickedFileType.value == "docx") {
      //   response = await client.addDoc$PdfApi(pickedFile.value!);
      // }
      if (response != null &&
          response.status == "success" &&
          (response.url ?? '').isNotEmpty) {
        return response.url!.toString();
      }
      MyUtils.showToast(message: "File upload failed");
      return null;
    } catch (e) {
      debugPrint("Upload error: $e");
      MyUtils.showToast(message: "File upload failed");
      return null;
    } finally {
      isLoadingUpload.value = false;
    }
  }

  // ========= SEND (socket + api) =========
  void send() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      _sendMessageSocketThenApi();
    });
  }

  String _nowIsoUtc() => DateTime.now().toUtc().toIso8601String();

  String _resolveMsgType() {
    switch (pickedFileType.value) {
      case 'image':
        return 'IMAGE';
      case 'pdf':
        return 'PDF';
      case 'doc':
        return 'DOC';
      case 'docx':
        return 'DOCX';
      default:
        return 'TEXT';
    }
  }

  Future<void> _sendMessageSocketThenApi() async {
    if (isSending.value) return;
    final client = ApiClient();

    try {
      isSending.value = true;

      final loginToken = await SecureStorage().readSecureData("token");
      final mobileNo = await SecureStorage().readSecureData("mobile_no");
      final fileUrl = (pickedFile.value != null) ? await _uploadPickedFile() : null;

      // If file was expected but upload failed, stop.
      if (pickedFile.value != null && (fileUrl == null || fileUrl.isEmpty)) {
        isSending.value = false;
        return;
      }

      // private_message rules (based on provided payloads)
      // - Student -> always null
      // - Teacher -> normal: null
      // - Teacher -> @mention: private_message = <student_main_id>
      dynamic privateMessage;
      // if (role == 'teacher') {
      privateMessage = (selectedMsgId.isNotEmpty) ? int.tryParse(selectedMsgId) : null;
      // } else {
      //   privateMessage = null;
      // }

      final msgType = _resolveMsgType();
      final currentIsoUtc = _nowIsoUtc();

      // Receiver list for payload
      final List<Map<String, dynamic>> formattedReceiverNumbers = fiveMemberlist
          .map((m) => {
                "student_main_id": m.studentMainId,
                "mobilenumber": m.mobileNo,
              })
          .toList();

      // Sender detail string (include student_main_id + HEX color)
      final senderDetailStr = jsonEncode({
        "student_name": studentName,
        "student_number": studentNumber,
        "student_main_id": senderId,
        "color": _ensureHex(colorSTu),
      });

      // -------- Socket payload (same as API) --------
      final socketData = {
        "msg_id": int.parse(msgId),
        "chat_type": chatType,
        "group_id": int.parse(msgId),
        "link": fileUrl ?? "",
        "message": texController.text.trim(),
        "mobile_no": mobileNo,
        "msg_type": msgType,
        "private_message": privateMessage,
        "receiverMobileNumbers": formattedReceiverNumbers,
        "sender_detail": senderDetailStr,
        "sender_id": senderId,
        "sent_at": currentIsoUtc,
      };

      // Emit through socket
      SocketService.socket.emit('send_individual_message', socketData);
      debugPrint("Socket sent: $socketData");

      // Add locally for instant UX
      // getData.add(GetIndiMessages(
      //   msg_id:        socketData["msg_id"],
      //   chat_type:     socketData["chat_type"],
      //   link:          socketData["link"],
      //   msg_type:      socketData["msg_type"],
      //   sender_id:     socketData["sender_id"],
      //   senderDetails: SenderDetails(
      //     student_name:    studentName,
      //     student_number:  studentNumber,
      //     student_main_id: senderId,
      //     color:           _ensureHex(colorSTu),
      //   ),
      //   mobile_no:     socketData["mobile_no"],
      //   receiver_id:   null,
      //   group_id:      socketData["group_id"],
      //   message:       socketData["message"],
      //   sent_at:       socketData["sent_at"],
      //   chat_msg_id:   socketData["msg_id"],
      // ));

      _scrollToBottomDelay();

      // -------- REST API call (server of record) --------
      final apiData = {
        "msg_id": msgId,
        "sender_id": senderId,
        "sender_detail": senderDetailStr,
        "msg_type": msgType,
        "chat_type": chatType,
        "group_id": msgId,
        "mobile_no": mobileNo,
        "link": fileUrl,
        "private_message": privateMessage,
        "receiverMobileNumbers": formattedReceiverNumbers,
        "message": texController.text.trim(),
        "send_at": DateFormat("yyyy-MM-dd HH:mm:ss").format(DateTime.now()),
        "chat_id": null,
      };

      final resp = await client.sendIndiviMsg(apiData, "Bearer $loginToken");
      if (resp.status != true) {
        debugPrint("API sendIndiviMsg failed: ${resp.message}");
      }

      // Cleanup state after successful send
      texController.clear();
      selectedMsgId = "";
      clearPickedFile();
      isTextNotEmpty.value = false;
    } catch (e, st) {
      debugPrint("Send error: $e\n$st");
    } finally {
      isSending.value = false;
    }
  }

  // ========= Fetch =========
  // Future<void> GetMessages() async {
  //   final client = ApiClient();
  //   try {
  //     final loginToken = await SecureStorage().readSecureData("token");
  //     final resp = await client.getIndividualChatMessages(
  //       int.parse(msgId),
  //       senderId,
  //       "Bearer $loginToken",
  //     );
  //
  //     // Populate lists
  //     fiveMemberIndivdualList.value = resp.five_numbers_Details ?? [];
  //     groupMemeber.value            = resp.groupMember ?? [];
  //
  //     if (resp.status == true) {
  //       getData.value = resp.messages ?? [];
  //       if (resp.messages?.isNotEmpty == true) {
  //         _scrollToBottomDelay();
  //       }
  //       if (!hasLoad.value && scrollController.hasClients) {
  //         _scrollToBottomNow();
  //         hasLoad.value = true;
  //       }
  //     } else {
  //       debugPrint("GetMessages status false");
  //     }
  //   } catch (e) {
  //     debugPrint("GetMessages error: $e");
  //   }
  // }

  Future<void> GetMessages() async {
    final client = ApiClient();
    var loginToken = await SecureStorage().readSecureData("token");
    try {
      final GetIndividualMessageResponse response =
          await client.getIndividualChatMessages(
        int.parse(msgId),
        senderId,
        "Bearer $loginToken",
      );

      if (response.status == true) {
        // ✅ Fill teacherIds from whichever field your model exposes.
        // Prefer a typed list if you have it; otherwise do dynamic parsing safely.
        final ids = <int>[];

        // If your model has response.studentIds (List<int>), use that:
        try {
          final dynamic sIds = (response as dynamic).studentIds;
          if (sIds is List) {
            for (final e in sIds) {
              final v = _asInt(e);
              if (v != null) ids.add(v);
            }
          }
        } catch (_) {}

        // Fallback: from five_numbers_Details (your log shows teachers there)
        if (ids.isEmpty && response.five_numbers_Details != null) {
          for (final t in response.five_numbers_Details!) {
            final v = _asInt(t.student_main_id);
            if (v != null) ids.add(v);
          }
        }

        teacherIds
          ..clear()
          ..addAll(ids);

        // Normal UI data
        getData.value = response.messages ?? [];
        fiveMemberIndivdualList.value = response.five_numbers_Details ?? [];
        groupMemeber.value = response.groupMember ?? [];

        if (response.messages?.isNotEmpty == true) {
          _scrollToBottomDelay();
        }
        if (!hasLoad.value && scrollController.hasClients) {
          scrollController.jumpTo(scrollController.position.maxScrollExtent);
          hasLoad.value = true;
        }
      } else {
        fiveMemberIndivdualList.value = response.five_numbers_Details ?? [];
      }
    } catch (e) {
      print("Error fetching group chat messages: $e");
    }
  }
}

class SocketService {
  static late IO.Socket socket;
  String connectionStatus = "Disconnected";
  final String baseUrl;

  SocketService(this.baseUrl);

  void connect() {
    socket = IO.io(baseUrl, <String, dynamic>{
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
    debugPrint('Connected to socket');
  }

  void _onDisconnect() {
    connectionStatus = "Disconnected";
    debugPrint('Socket disconnected');
  }

  void _onMessageReceived(dynamic data) {
    debugPrint('Socket message: $data');
  }

  void disconnect() {
    socket.disconnect();
  }
}
