// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchResponse _$SearchResponseFromJson(Map<String, dynamic> json) =>
    SearchResponse(
      status: json['status'] as bool?,
      length: (json['length'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => SearchData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchResponseToJson(SearchResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'length': instance.length,
      'message': instance.message,
      'data': instance.data,
    };

SearchData _$SearchDataFromJson(Map<String, dynamic> json) => SearchData(
      sended_msg_id: (json['sended_msg_id'] as num?)?.toInt(),
      msg_id: (json['msg_id'] as num?)?.toInt(),
      mobile_no: json['mobile_no'] as String?,
      sch_short_nm: json['sch_short_nm'] as String?,
      scholar_no: json['scholar_no'] as String?,
      sended_date: json['sended_date'] as String?,
      sended_by: (json['sended_by'] as num?)?.toInt(),
      is_seen: json['is_seen'],
      seen_on: json['seen_on'],
      is_starred: json['is_starred'],
      starred_on: json['starred_on'],
      is_reply_done: json['is_reply_done'],
      reply_on: json['reply_on'],
      is_fcm_sended: (json['is_fcm_sended'] as num?)?.toInt(),
      admission_id: (json['admission_id'] as num?)?.toInt(),
      class_subject_videos_id:
          (json['class_subject_videos_id'] as num?)?.toInt(),
      class_id: (json['class_id'] as num?)?.toInt(),
      subject_id: (json['subject_id'] as num?)?.toInt(),
      msg_mst: json['msg_mst'] == null
          ? null
          : MsgMst.fromJson(json['msg_mst'] as Map<String, dynamic>),
      student: json['student'] == null
          ? null
          : Student.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SearchDataToJson(SearchData instance) =>
    <String, dynamic>{
      'sended_msg_id': instance.sended_msg_id,
      'msg_id': instance.msg_id,
      'mobile_no': instance.mobile_no,
      'sch_short_nm': instance.sch_short_nm,
      'scholar_no': instance.scholar_no,
      'sended_date': instance.sended_date,
      'sended_by': instance.sended_by,
      'is_seen': instance.is_seen,
      'seen_on': instance.seen_on,
      'is_starred': instance.is_starred,
      'starred_on': instance.starred_on,
      'is_reply_done': instance.is_reply_done,
      'reply_on': instance.reply_on,
      'is_fcm_sended': instance.is_fcm_sended,
      'admission_id': instance.admission_id,
      'class_subject_videos_id': instance.class_subject_videos_id,
      'class_id': instance.class_id,
      'subject_id': instance.subject_id,
      'msg_mst': instance.msg_mst,
      'student': instance.student,
    };

MsgMst _$MsgMstFromJson(Map<String, dynamic> json) => MsgMst(
      msg_id: (json['msg_id'] as num?)?.toInt(),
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
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$MsgMstToJson(MsgMst instance) => <String, dynamic>{
      'msg_id': instance.msg_id,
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
      'createdAt': instance.createdAt,
    };

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      color: json['color'] as String?,
      student_number: (json['student_number'] as num?)?.toInt(),
      student_family_mobile_number:
          json['student_family_mobile_number'] as String?,
      tab_active_by_mobile: json['tab_active_by_mobile'],
      tab_active_status: (json['tab_active_status'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'color': instance.color,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
      'tab_active_by_mobile': instance.tab_active_by_mobile,
      'tab_active_status': instance.tab_active_status,
    };
