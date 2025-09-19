// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_msg_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenMsgResponse _$OpenMsgResponseFromJson(Map<String, dynamic> json) =>
    OpenMsgResponse(
      status: json['status'] as bool?,
      data: json['data'] == null
          ? null
          : OpenMsgData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OpenMsgResponseToJson(OpenMsgResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

OpenMsgData _$OpenMsgDataFromJson(Map<String, dynamic> json) => OpenMsgData(
      msg_detail: json['msg_detail'] == null
          ? null
          : MsgDetail.fromJson(json['msg_detail'] as Map<String, dynamic>),
      msg_body: (json['msg_body'] as List<dynamic>?)
          ?.map((e) => MsgBody.fromJson(e as Map<String, dynamic>))
          .toList(),
      is_reply_done: (json['is_reply_done'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OpenMsgDataToJson(OpenMsgData instance) =>
    <String, dynamic>{
      'msg_detail': instance.msg_detail,
      'msg_body': instance.msg_body,
      'is_reply_done': instance.is_reply_done,
    };

MsgDetail _$MsgDetailFromJson(Map<String, dynamic> json) => MsgDetail(
      msg_id: (json['msg_id'] as num?)?.toInt(),
      msg_chat_type: json['msg_chat_type'] as String?,
      five_mobile_number: json['five_mobile_number'] as String?,
      subject_text: json['subject_text'] as String?,
      show_upto: json['show_upto'] as String?,
      msg_priority: (json['msg_priority'] as num?)?.toInt(),
      msg_sgroup_id: (json['msg_sgroup_id'] as num?)?.toInt(),
      is_reply_type: (json['is_reply_type'] as num?)?.toInt(),
      is_reply_required_any: (json['is_reply_required_any'] as num?)?.toInt(),
      is_active: (json['is_active'] as num?)?.toInt(),
      entry_date: json['entry_date'],
      entry_by: (json['entry_by'] as num?)?.toInt(),
      edit_date: json['edit_date'],
      edit_by: json['edit_by'],
      school_id: json['school_id'] as String?,
      no_of_recipients: (json['no_of_recipients'] as num?)?.toInt(),
      seen: (json['seen'] as num?)?.toInt(),
      respond: (json['respond'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$MsgDetailToJson(MsgDetail instance) => <String, dynamic>{
      'msg_id': instance.msg_id,
      'msg_chat_type': instance.msg_chat_type,
      'five_mobile_number': instance.five_mobile_number,
      'subject_text': instance.subject_text,
      'show_upto': instance.show_upto,
      'msg_priority': instance.msg_priority,
      'msg_sgroup_id': instance.msg_sgroup_id,
      'is_reply_type': instance.is_reply_type,
      'is_reply_required_any': instance.is_reply_required_any,
      'is_active': instance.is_active,
      'entry_date': instance.entry_date,
      'entry_by': instance.entry_by,
      'edit_date': instance.edit_date,
      'edit_by': instance.edit_by,
      'school_id': instance.school_id,
      'no_of_recipients': instance.no_of_recipients,
      'seen': instance.seen,
      'respond': instance.respond,
      'createdAt': instance.createdAt,
    };

MsgBody _$MsgBodyFromJson(Map<String, dynamic> json) => MsgBody(
      msg_type: json['msg_type'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => TypeDataList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MsgBodyToJson(MsgBody instance) => <String, dynamic>{
      'msg_type': instance.msg_type,
      'data': instance.data,
    };

TypeDataList _$TypeDataListFromJson(Map<String, dynamic> json) => TypeDataList(
      msg_body_id: (json['msg_body_id'] as num?)?.toInt(),
      msg_id: (json['msg_id'] as num?)?.toInt(),
      msg_type: json['msg_type'] as String?,
      data_text: json['data_text'] == null
          ? null
          : DataText.fromJson(json['data_text'] as Map<String, dynamic>),
      is_reply_required: (json['is_reply_required'] as num?)?.toInt(),
      ordersno: (json['ordersno'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TypeDataListToJson(TypeDataList instance) =>
    <String, dynamic>{
      'msg_body_id': instance.msg_body_id,
      'msg_id': instance.msg_id,
      'msg_type': instance.msg_type,
      'data_text': instance.data_text,
      'is_reply_required': instance.is_reply_required,
      'ordersno': instance.ordersno,
    };

DataText _$DataTextFromJson(Map<String, dynamic> json) => DataText(
      title: json['title'] as String?,
      text: json['text'] as String?,
      link: json['link'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => OptionsData.fromJson(e as Map<String, dynamic>))
          .toList(),
      placeholder: json['placeholder'] as String?,
    );

Map<String, dynamic> _$DataTextToJson(DataText instance) => <String, dynamic>{
      'title': instance.title,
      'text': instance.text,
      'link': instance.link,
      'options': instance.options,
      'placeholder': instance.placeholder,
    };

OptionsData _$OptionsDataFromJson(Map<String, dynamic> json) => OptionsData(
      option: json['option'] as String?,
      isSelect: json['isSelect'] as bool? ?? false,
    );

Map<String, dynamic> _$OptionsDataToJson(OptionsData instance) =>
    <String, dynamic>{
      'option': instance.option,
      'isSelect': instance.isSelect,
    };
