// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_individual_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetIndividualMessageResponse _$GetIndividualMessageResponseFromJson(
        Map<String, dynamic> json) =>
    GetIndividualMessageResponse(
      status: json['status'] as bool?,
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => GetIndiMessages.fromJson(e as Map<String, dynamic>))
          .toList(),
      length: (json['length'] as num?)?.toInt(),
      studentIds: (json['studentIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      five_numbers_Details: (json['five_numbers_Details'] as List<dynamic>?)
          ?.map(
              (e) => FiveNumbersDetailsIndi.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..groupMember = (json['groupMember'] as List<dynamic>?)
        ?.map((e) => GroupMember.fromJson(e as Map<String, dynamic>))
        .toList();

Map<String, dynamic> _$GetIndividualMessageResponseToJson(
        GetIndividualMessageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'messages': instance.messages,
      'length': instance.length,
      'studentIds': instance.studentIds,
      'five_numbers_Details': instance.five_numbers_Details,
      'groupMember': instance.groupMember,
    };

GetIndiMessages _$GetIndiMessagesFromJson(Map<String, dynamic> json) =>
    GetIndiMessages(
      chat_msg_id: (json['chat_msg_id'] as num?)?.toInt(),
      msg_id: (json['msg_id'] as num?)?.toInt(),
      chat_type: json['chat_type'] as String?,
      link: json['link'] as String?,
      msg_type: json['msg_type'] as String?,
      sender_id: (json['sender_id'] as num?)?.toInt(),
      sender_detail: json['sender_detail'] as String?,
      mobile_no: json['mobile_no'] as String?,
      private_message: json['private_message'],
      receiver_id: json['receiver_id'] as String?,
      group_id: (json['group_id'] as num?)?.toInt(),
      message: json['message'] as String?,
      sent_at: json['sent_at'] as String?,
      chat_id: json['chat_id'],
      messageDetails: json['messageDetails'] == null
          ? null
          : MessageDetails.fromJson(
              json['messageDetails'] as Map<String, dynamic>),
      senderDetails: json['senderDetails'] == null
          ? null
          : SenderDetails.fromJson(
              json['senderDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetIndiMessagesToJson(GetIndiMessages instance) =>
    <String, dynamic>{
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
      'messageDetails': instance.messageDetails,
      'senderDetails': instance.senderDetails,
    };

MessageDetails _$MessageDetailsFromJson(Map<String, dynamic> json) =>
    MessageDetails(
      msg_id: (json['msg_id'] as num?)?.toInt(),
      five_mobile_number: (json['five_mobile_number'] as List<dynamic>?)
          ?.map((e) => FiveMobile.fromJson(e as Map<String, dynamic>))
          .toList(),
      msg_chat_type: json['msg_chat_type'] as String?,
    );

Map<String, dynamic> _$MessageDetailsToJson(MessageDetails instance) =>
    <String, dynamic>{
      'msg_id': instance.msg_id,
      'five_mobile_number': instance.five_mobile_number,
      'msg_chat_type': instance.msg_chat_type,
    };

FiveMobile _$FiveMobileFromJson(Map<String, dynamic> json) => FiveMobile(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      mobile_no: (json['mobile_no'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FiveMobileToJson(FiveMobile instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'mobile_no': instance.mobile_no,
    };

SenderDetails _$SenderDetailsFromJson(Map<String, dynamic> json) =>
    SenderDetails(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      student_number: (json['student_number'] as num?)?.toInt(),
      color: json['color'] as String?,
    );

Map<String, dynamic> _$SenderDetailsToJson(SenderDetails instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'student_number': instance.student_number,
      'color': instance.color,
    };

FiveNumbersDetailsIndi _$FiveNumbersDetailsIndiFromJson(
        Map<String, dynamic> json) =>
    FiveNumbersDetailsIndi(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      student_number: json['student_number'],
      student_family_mobile_number:
          json['student_family_mobile_number'] as String?,
    );

Map<String, dynamic> _$FiveNumbersDetailsIndiToJson(
        FiveNumbersDetailsIndi instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
    };

GroupMember _$GroupMemberFromJson(Map<String, dynamic> json) => GroupMember(
      mobile_no: json['mobile_no'] as String?,
      student_name: json['student_name'] as String?,
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_number: (json['student_number'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GroupMemberToJson(GroupMember instance) =>
    <String, dynamic>{
      'mobile_no': instance.mobile_no,
      'student_name': instance.student_name,
      'student_main_id': instance.student_main_id,
      'student_number': instance.student_number,
    };
