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
import 'package:video_compress/video_compress.dart';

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

  bool _shouldRenderIncoming(Map<String, dynamic> data) {
    final int me = studentNumber;
    final bool iAmTeacher = _isTeacher(me);

    final int sender = _asInt(data['sender_id']) ?? -1;
    final bool senderIsTeacher = _isTeacher(sender);

    // Get private_message value - this should be student_main_id
    final int? privateTo = _asInt(data['private_message']);

    print("👤 Current user: $me (teacher: $iAmTeacher)");
    print("📨 Sender: $sender (teacher: $senderIsTeacher)");
    print("🔒 Private to: $privateTo");

    // If it's a private message
    if (privateTo != null) {
      // print("🔐 This is a PRIVATE message targeted to: $privateTo");
      print("🔐 This is a PRIVATE message targeted to student_number: $privateTo");
      // Private message visibility rules:
      // 1. The sender always sees their own message
      if (me == sender) {
        print("✅ Rendering: I am the sender");
        return true;
      }

      // 2. The targeted recipient sees the message
      if (me == privateTo) {
        print("✅ Rendering: I am the targeted recipient");
        return true;
      }

      // 3. All teachers can see private messages (regardless of target)
      if (iAmTeacher) {
        print("✅ Rendering: I am a teacher, can see all private messages");
        return true;
      }

      // 4. Other students cannot see private messages not meant for them
      print("🚫 Rendering: I am not sender, not recipient, not teacher");
      return false;
    }
    // Public message
    else {
      print("🌐 This is a PUBLIC message");

      // Public message visibility rules:
      if (senderIsTeacher) {
        // Teacher public message: visible to ALL
        print("✅ Rendering: Public teacher message - visible to all");
        return true;
      } else {
        // Student public message: visible only to teachers and the sender
        if (iAmTeacher || me == sender) {
          print("✅ Rendering: Public student message - I am teacher or sender");
          return true;
        } else {
          print("🚫 Rendering: Public student message - I am another student");
          return false;
        }
      }
    }
  }

  void _bindSocketListeners() {
    print("🔌 Binding socket listeners...");

    // Remove ALL previous listeners to avoid duplicates
    SocketService.socket.off('receive_individual_message');

    SocketService.socket.on('receive_individual_message', (raw) {
      print("📨 Socket message received: $raw");

      try {
        final Map<String, dynamic> data = (raw is Map<String, dynamic>)
            ? raw
            : Map<String, dynamic>.from(raw as dynamic);

        final int incomingSenderId = _asInt(data['sender_id']) ?? -1;
        final bool isSelf = incomingSenderId == senderId;

        print("👤 Incoming sender: $incomingSenderId, Current user: $senderId, Is Self: $isSelf");

        // Ignore messages I shouldn't see (except my own)
        if (!isSelf && !_shouldRenderIncoming(data)) {
          print("🚫 Message filtered out by visibility rules");
          return;
        }
        print("✅ Message passed visibility check, rendering...");

        // Parse sender_detail safely
        Map<String, dynamic> senderDetail = {};
        try {
          final sd = data['sender_detail'];
          if (sd is String) {
            senderDetail = jsonDecode(sd);
          } else if (sd is Map) {
            senderDetail = Map<String, dynamic>.from(sd);
          }
        } catch (e) {
          print("❌ Error parsing sender_detail: $e");
          senderDetail = {};
        }

        // Create the message object
        final newMessage = GetIndiMessages(
          msg_id: _asInt(data["msg_id"]),
          chat_type: data["chat_type"]?.toString(),
          sender_id: incomingSenderId,
          senderDetails: SenderDetails(
            student_name: senderDetail["student_name"]?.toString() ?? 'Unknown',
            student_number: _asInt(senderDetail["student_number"]) ?? 0,
            color: senderDetail["color"]?.toString(),
            student_main_id: _asInt(senderDetail["student_main_id"]),
          ),
          group_id: _asInt(data["group_id"]),
          chat_msg_id: _asInt(data["chat_msg_id"]),
          link: data["link"]?.toString(),
          message: data["message"]?.toString(),
          mobile_no: data["mobile_no"]?.toString(),
          msg_type: data["msg_type"]?.toString(),
          sent_at: data["sent_at"]?.toString() ?? DateTime.now().toUtc().toIso8601String(),
          receiver_id: null,
        );

        print("✅ Adding new message to UI: ${newMessage.message}");

        // Use update() to ensure UI refresh
        getData.add(newMessage);
        update(); // This forces Obx to rebuild

        _scrollToBottomDelay();

      } catch (e, stackTrace) {
        print("❌ Socket parse error: $e");
        print("Stack trace: $stackTrace");
      }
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

      // pickedFile.value = File(image.path);
      pickedFile.value = await compressVideo(File(image.path));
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
    final result = await FilePicker.platform.pickFiles(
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


  // ========= Upload =========
  Future<String?> _uploadPickedFile() async {
    if (pickedFile.value == null) return null;
    AddImageResponse? response;
    final client = ApiClient();
    isLoadingUpload.value = true;
    try {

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

  Future<void> _sendMessageSocketThenApi() async {
    if (isSending.value) return;
    final client = ApiClient();

    try {
      isSending.value = true;

      final loginToken = await SecureStorage().readSecureData("token");
      final mobileNo = await SecureStorage().readSecureData("mobile_no");
      final fileUrl = (pickedFile.value != null) ? await _uploadPickedFile() : null;

      // 2️⃣ Guard: if file failed to upload
      if (pickedFile.value != null && (fileUrl == null || fileUrl.isEmpty)) {
        MyUtils.showToast(message: "File upload failed, please retry.");
        return;
      }




      dynamic privateMessage = null;
      if (selectedMsgId.isNotEmpty) {
        final selectedMember = groupMemeber.firstWhere(
                (m) => m.student_main_id?.toString() == selectedMsgId,
            orElse: () => GroupMember()
        );
        privateMessage = selectedMember.student_number;
      }


      print("Private message data ::: $privateMessage (student_main_id)");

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
              if (v != null){
                ids.add(v);
              }
            }
          }
        } catch (_) {}

        // Fallback: from five_numbers_Details (your log shows teachers there)
        if (ids.isEmpty && response.five_numbers_Details != null) {
          for (final t in response.five_numbers_Details!) {
            final v = _asInt(t.student_number);
            if (v != null){
              ids.add(v);
            }
          }
        }

        teacherIds
          ..clear()
          ..addAll(ids);

        print("👩‍🏫 Teacher IDs loaded: ${teacherIds.toList()}");
        print("Total Teachers Found: ${teacherIds.length}");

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
