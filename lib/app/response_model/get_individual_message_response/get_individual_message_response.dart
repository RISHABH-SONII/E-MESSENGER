import 'package:json_annotation/json_annotation.dart';

part 'get_individual_message_response.g.dart';

@JsonSerializable()
class GetIndividualMessageResponse {
  bool? status;
  List<GetIndiMessages>? messages;
  int? length;
  List<int>? studentIds;
  List<FiveNumbersDetailsIndi>? five_numbers_Details;
  List<GroupMember>? groupMember;

  GetIndividualMessageResponse({this.status, this.messages, this.length, this.studentIds, this.five_numbers_Details});
  factory GetIndividualMessageResponse.fromJson(Map<String, dynamic> json) => _$GetIndividualMessageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GetIndividualMessageResponseToJson(this);
}

@JsonSerializable()
class GetIndiMessages {
  int? chat_msg_id;
  int? msg_id;
  String? chat_type;
  String? link;
  String? msg_type;
  int? sender_id;
  String? sender_detail;
  String? mobile_no;
  dynamic? private_message;
  String? receiver_id;
  int? group_id;
  String? message;
  String? sent_at;
  dynamic? chat_id;
  MessageDetails? messageDetails;
  SenderDetails? senderDetails;

  GetIndiMessages({this.chat_msg_id, this.msg_id, this.chat_type, this.link, this.msg_type, this.sender_id, this.sender_detail, this.mobile_no,this.private_message, this.receiver_id, this.group_id, this.message, this.sent_at, this.chat_id, this.messageDetails, this.senderDetails});

  factory GetIndiMessages.fromJson(Map<String, dynamic> json) => _$GetIndiMessagesFromJson(json);
  Map<String, dynamic> toJson() => _$GetIndiMessagesToJson(this);
}

@JsonSerializable()
class MessageDetails {
  int? msg_id;
  List<FiveMobile>? five_mobile_number;
  String? msg_chat_type;

  MessageDetails({this.msg_id, this.five_mobile_number, this.msg_chat_type});

  factory MessageDetails.fromJson(Map<String, dynamic> json) => _$MessageDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$MessageDetailsToJson(this);
}

@JsonSerializable()
class FiveMobile {
  int? student_main_id;
  int? mobile_no;

  FiveMobile({this.student_main_id, this.mobile_no});
  factory FiveMobile.fromJson(Map<String, dynamic> json) => _$FiveMobileFromJson(json);
  Map<String, dynamic> toJson() => _$FiveMobileToJson(this);
}

@JsonSerializable()
class SenderDetails {
  int? student_main_id;
  String? student_name;
  int? student_number;
  String? color;

  SenderDetails({this.student_main_id, this.student_name, this.student_number, this.color});

  factory SenderDetails.fromJson(Map<String, dynamic> json) => _$SenderDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$SenderDetailsToJson(this);
}

@JsonSerializable()
class FiveNumbersDetailsIndi {
  int? student_main_id;
  String? student_name;
  dynamic student_number;
  String? student_family_mobile_number;

  FiveNumbersDetailsIndi({this.student_main_id, this.student_name, this.student_number, this.student_family_mobile_number});
  factory FiveNumbersDetailsIndi.fromJson(Map<String, dynamic> json) => _$FiveNumbersDetailsIndiFromJson(json);
  Map<String, dynamic> toJson() => _$FiveNumbersDetailsIndiToJson(this);
}
@JsonSerializable()

class GroupMember {
  String? mobile_no;
  String? student_name;
  int? student_main_id;
  int? student_number;

  GroupMember({this.mobile_no, this.student_name, this.student_main_id,this.student_number});

  factory GroupMember.fromJson(Map<String, dynamic> json) => _$GroupMemberFromJson(json);
  Map<String, dynamic> toJson() => _$GroupMemberToJson(this);
}