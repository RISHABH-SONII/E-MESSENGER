import 'package:json_annotation/json_annotation.dart';
part 'send_reply_response.g.dart';
@JsonSerializable()
class SendReplyResponse {
  bool? status;
  String? message;
  RepliedMessage? repliedMessage;
  List<RepliedMsgBodies>? repliedMsgBodies;

  SendReplyResponse(
      {this.status, this.message, this.repliedMessage, this.repliedMsgBodies});

  factory SendReplyResponse.fromJson(Map<String, dynamic> json) => _$SendReplyResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SendReplyResponseToJson(this);

}
@JsonSerializable()
class RepliedMessage {
  int? replied_msg_id;
  int? sended_msg_id;
  String? msg_id;
  int? mobile_no;
  int? student_main_id;
  String? student_number;
  String? reply_date_time;

  RepliedMessage(
      {this.replied_msg_id,
        this.sended_msg_id,
        this.msg_id,
        this.mobile_no,
        this.student_main_id,
        this.student_number,
        this.reply_date_time});
  factory RepliedMessage.fromJson(Map<String, dynamic> json) => _$RepliedMessageFromJson(json);
  Map<String, dynamic> toJson() => _$RepliedMessageToJson(this);


}

@JsonSerializable()
class RepliedMsgBodies {
  int? replied_msg_d_id;
  int? replied_msg_id;
  int? msg_body_id;
  String? msg_type;
  String? data_reply_text;

  RepliedMsgBodies(
      {this.replied_msg_d_id,
        this.replied_msg_id,
        this.msg_body_id,
        this.msg_type,
        this.data_reply_text});
  factory RepliedMsgBodies.fromJson(Map<String, dynamic> json) => _$RepliedMsgBodiesFromJson(json);
  Map<String, dynamic> toJson() => _$RepliedMsgBodiesToJson(this);

}
@JsonSerializable()
class SendResponse {
  bool? status;
  String? message;
  SendResponse(
      {this.status, this.message});

  factory SendResponse.fromJson(Map<String, dynamic> json) => _$SendResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SendResponseToJson(this);
}


