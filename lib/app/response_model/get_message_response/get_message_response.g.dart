// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMessageResponse _$GetMessageResponseFromJson(Map<String, dynamic> json) =>
    GetMessageResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GetData.fromJson(e as Map<String, dynamic>))
          .toList(),
      five_numbers_Details: (json['five_numbers_Details'] as List<dynamic>?)
          ?.map((e) => FiveNumbersDetails.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMessageResponseToJson(GetMessageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'five_numbers_Details': instance.five_numbers_Details,
    };

GetData _$GetDataFromJson(Map<String, dynamic> json) => GetData(
      chat_msg_id: (json['chat_msg_id'] as num?)?.toInt(),
      msg_id: (json['msg_id'] as num?)?.toInt(),
      chat_type: json['chat_type'] as String?,
      link: json['link'] as String?,
      msg_type: json['msg_type'] as String?,
      sender_id: (json['sender_id'] as num?)?.toInt(),
      sender_detail: json['sender_detail'] as String?,
      mobile_no: json['mobile_no'],
      private_message: json['private_message'],
      receiver_id: json['receiver_id'],
      group_id: (json['group_id'] as num?)?.toInt(),
      message: json['message'] as String?,
      sent_at: json['sent_at'] as String?,
      chat_id: json['chat_id'],
      senderDetails: json['senderDetails'] == null
          ? null
          : SenderDetails.fromJson(
              json['senderDetails'] as Map<String, dynamic>),
      receiverDetails: json['receiverDetails'],
    );

Map<String, dynamic> _$GetDataToJson(GetData instance) => <String, dynamic>{
      'chat_msg_id': instance.chat_msg_id,
      'msg_id': instance.msg_id,
      'chat_type': instance.chat_type,
      'link': instance.link,
      'msg_type': instance.msg_type,
      'sender_id': instance.sender_id,
      'sender_detail': instance.sender_detail,
      'mobile_no': instance.mobile_no,
      'private_message': instance.private_message,
      'receiver_id': instance.receiver_id,
      'group_id': instance.group_id,
      'message': instance.message,
      'sent_at': instance.sent_at,
      'chat_id': instance.chat_id,
      'senderDetails': instance.senderDetails,
      'receiverDetails': instance.receiverDetails,
    };

SenderDetails _$SenderDetailsFromJson(Map<String, dynamic> json) =>
    SenderDetails(
      student_name: json['student_name'] as String?,
      student_number: json['student_number'],
      color: json['color'] as String?,
    );

Map<String, dynamic> _$SenderDetailsToJson(SenderDetails instance) =>
    <String, dynamic>{
      'student_name': instance.student_name,
      'student_number': instance.student_number,
      'color': instance.color,
    };

FiveNumbersDetails _$FiveNumbersDetailsFromJson(Map<String, dynamic> json) =>
    FiveNumbersDetails(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      student_number: (json['student_number'] as num?)?.toInt(),
      student_family_mobile_number:
          json['student_family_mobile_number'] as String?,
    );

Map<String, dynamic> _$FiveNumbersDetailsToJson(FiveNumbersDetails instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
    };
