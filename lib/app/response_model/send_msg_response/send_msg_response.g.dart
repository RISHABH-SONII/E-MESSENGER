// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_msg_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageResponse _$SendMessageResponseFromJson(Map<String, dynamic> json) =>
    SendMessageResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SendData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendMessageResponseToJson(
        SendMessageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SendData _$SendDataFromJson(Map<String, dynamic> json) => SendData(
      sent_at: json['sent_at'] as String?,
      chat_msg_id: (json['chat_msg_id'] as num?)?.toInt(),
      sender_id: (json['sender_id'] as num?)?.toInt(),
      msg_id: json['msg_id'],
      mobile_no: json['mobile_no'],
      chat_type: json['chat_type'] as String?,
      group_id: json['group_id'],
      receiver_id: json['receiver_id'],
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SendDataToJson(SendData instance) => <String, dynamic>{
      'sent_at': instance.sent_at,
      'chat_msg_id': instance.chat_msg_id,
      'sender_id': instance.sender_id,
      'msg_id': instance.msg_id,
      'mobile_no': instance.mobile_no,
      'chat_type': instance.chat_type,
      'group_id': instance.group_id,
      'receiver_id': instance.receiver_id,
      'message': instance.message,
    };
