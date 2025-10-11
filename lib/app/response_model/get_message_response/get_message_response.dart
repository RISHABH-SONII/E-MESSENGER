import 'package:json_annotation/json_annotation.dart';

part 'get_message_response.g.dart';

@JsonSerializable()
class GetMessageResponse {
  bool? status;
  String? message;
  List<GetData>? data;
  List<FiveNumbersDetails>? five_numbers_Details;

  GetMessageResponse({this.status, this.message, this.data, this.five_numbers_Details});
  factory GetMessageResponse.fromJson(Map<String, dynamic> json) => _$GetMessageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$GetMessageResponseToJson(this);
}

@JsonSerializable()
class GetData {
  int? chat_msg_id;
  int? msg_id;
  String? chat_type;
  String? link;
  int? sender_id;
  dynamic mobile_no;
  dynamic? receiver_id;
  int? group_id;
  String? message;
  String? msg_type;
  String? sent_at;
  SenderDetails? senderDetails;
  dynamic? receiver;

  GetData({this.chat_msg_id, this.msg_id, this.chat_type, this.sender_id, this.mobile_no, this.receiver_id, this.group_id, this.message, this.sent_at, this.senderDetails, this.receiver, this.link, this.msg_type});
  factory GetData.fromJson(Map<String, dynamic> json) => _$GetDataFromJson(json);
  Map<String, dynamic> toJson() => _$GetDataToJson(this);
}

@JsonSerializable()
class SenderDetails {
  String? student_name;
  int? student_number;
  String? color;

  SenderDetails({this.student_name, this.student_number, this.color});
  factory SenderDetails.fromJson(Map<String, dynamic> json) => _$SenderDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$SenderDetailsToJson(this);
}

@JsonSerializable()
class FiveNumbersDetails {
  int? student_main_id;
  String? student_name;
  int? student_number;
  String? student_family_mobile_number;

  FiveNumbersDetails({this.student_main_id, this.student_name, this.student_number, this.student_family_mobile_number});
  factory FiveNumbersDetails.fromJson(Map<String, dynamic> json) => _$FiveNumbersDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$FiveNumbersDetailsToJson(this);
}
