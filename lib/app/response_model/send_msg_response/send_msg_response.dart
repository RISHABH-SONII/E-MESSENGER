import 'package:json_annotation/json_annotation.dart';

part 'send_msg_response.g.dart';

@JsonSerializable()
class SendMessageResponse {
  bool? status;
  String? message;
  SendData? data;

  SendMessageResponse({this.status, this.message, this.data});
  factory SendMessageResponse.fromJson(Map<String, dynamic> json) => _$SendMessageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SendMessageResponseToJson(this);
}

@JsonSerializable()
class SendData {
  String? sent_at;
  int? chat_msg_id;
  int? sender_id;
  dynamic? msg_id;
  dynamic? mobile_no;
  String? chat_type;
  dynamic? group_id;
  dynamic? receiver_id;
  String? message;

  SendData({this.sent_at, this.chat_msg_id, this.sender_id, this.msg_id, this.mobile_no, this.chat_type, this.group_id, this.receiver_id, this.message});
  factory SendData.fromJson(Map<String, dynamic> json) => _$SendDataFromJson(json);
  Map<String, dynamic> toJson() => _$SendDataToJson(this);
}

/*
@JsonSerializable()

class SendMessageResponse {
  bool? status;
  DataIndi? data;

  SendMessageResponse({this.status, this.data});

  factory SendMessageResponse.fromJson(Map<String, dynamic> json) => _$SendMessageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SendMessageResponseToJson(this);
}
@JsonSerializable()
class DataIndi {
  Messages? messages;

  DataIndi({this.messages});
  factory SendData.fromJson(Map<String, dynamic> json) => _$SendDataFromJson(json);
  Map<String, dynamic> toJson() => _$SendDataToJson(this);

}
@JsonSerializable()

class Messages {
  String? sentAt;
  int? chatMsgId;
  int? msgId;
  String? msgType;
  Null? link;
  int? senderId;
  String? senderDetail;
  String? chatType;
  String? mobileNo;
  int? groupId;
  String? message;
  String? receiverId;

  Messages(
      {this.sentAt,
        this.chatMsgId,
        this.msgId,
        this.msgType,
        this.link,
        this.senderId,
        this.senderDetail,
        this.chatType,
        this.mobileNo,
        this.groupId,
        this.message,
        this.receiverId});

  factory SendData.fromJson(Map<String, dynamic> json) => _$SendDataFromJson(json);
  Map<String, dynamic> toJson() => _$SendDataToJson(this);
}*/
