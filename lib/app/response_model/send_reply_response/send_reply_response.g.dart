// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_reply_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendReplyResponse _$SendReplyResponseFromJson(Map<String, dynamic> json) =>
    SendReplyResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      repliedMessage: json['repliedMessage'] == null
          ? null
          : RepliedMessage.fromJson(
              json['repliedMessage'] as Map<String, dynamic>),
      repliedMsgBodies: (json['repliedMsgBodies'] as List<dynamic>?)
          ?.map((e) => RepliedMsgBodies.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SendReplyResponseToJson(SendReplyResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'repliedMessage': instance.repliedMessage,
      'repliedMsgBodies': instance.repliedMsgBodies,
    };

RepliedMessage _$RepliedMessageFromJson(Map<String, dynamic> json) =>
    RepliedMessage(
      replied_msg_id: (json['replied_msg_id'] as num?)?.toInt(),
      sended_msg_id: (json['sended_msg_id'] as num?)?.toInt(),
      msg_id: json['msg_id'] as String?,
      mobile_no: (json['mobile_no'] as num?)?.toInt(),
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_number: json['student_number'] as String?,
      reply_date_time: json['reply_date_time'] as String?,
    );

Map<String, dynamic> _$RepliedMessageToJson(RepliedMessage instance) =>
    <String, dynamic>{
      'replied_msg_id': instance.replied_msg_id,
      'sended_msg_id': instance.sended_msg_id,
      'msg_id': instance.msg_id,
      'mobile_no': instance.mobile_no,
      'student_main_id': instance.student_main_id,
      'student_number': instance.student_number,
      'reply_date_time': instance.reply_date_time,
    };

RepliedMsgBodies _$RepliedMsgBodiesFromJson(Map<String, dynamic> json) =>
    RepliedMsgBodies(
      replied_msg_d_id: (json['replied_msg_d_id'] as num?)?.toInt(),
      replied_msg_id: (json['replied_msg_id'] as num?)?.toInt(),
      msg_body_id: (json['msg_body_id'] as num?)?.toInt(),
      msg_type: json['msg_type'] as String?,
      data_reply_text: json['data_reply_text'] as String?,
    );

Map<String, dynamic> _$RepliedMsgBodiesToJson(RepliedMsgBodies instance) =>
    <String, dynamic>{
      'replied_msg_d_id': instance.replied_msg_d_id,
      'replied_msg_id': instance.replied_msg_id,
      'msg_body_id': instance.msg_body_id,
      'msg_type': instance.msg_type,
      'data_reply_text': instance.data_reply_text,
    };

SendResponse _$SendResponseFromJson(Map<String, dynamic> json) => SendResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SendResponseToJson(SendResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
