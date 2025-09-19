// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileResponse _$ProfileResponseFromJson(Map<String, dynamic> json) =>
    ProfileResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProfileData.fromJson(e as Map<String, dynamic>))
          .toList(),
      schools: (json['schools'] as List<dynamic>?)
          ?.map((e) => SchoolData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProfileResponseToJson(ProfileResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'schools': instance.schools,
    };

ProfileData _$ProfileDataFromJson(Map<String, dynamic> json) => ProfileData(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      student_dob: json['student_dob'] as String?,
      student_email: json['student_email'] as String?,
      scholar_type: json['scholar_type'] as String?,
      color: json['color'] as String?,
      student_number: (json['student_number'] as num?)?.toInt(),
      student_family_mobile_number:
          json['student_family_mobile_number'] as String?,
      tab_active_by_mobile: json['tab_active_by_mobile'] as String?,
      tab_active_status: (json['tab_active_status'] as num?)?.toInt(),
      sch_short_nm: json['sch_short_nm'] as String?,
      noticeMsg: json['noticeMsg'] as String?,
    );

Map<String, dynamic> _$ProfileDataToJson(ProfileData instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'color': instance.color,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
      'tab_active_by_mobile': instance.tab_active_by_mobile,
      'tab_active_status': instance.tab_active_status,
      'student_dob': instance.student_dob,
      'student_email': instance.student_email,
      'scholar_type': instance.scholar_type,
      'sch_short_nm': instance.sch_short_nm,
      'noticeMsg': instance.noticeMsg,
    };

SchoolData _$SchoolDataFromJson(Map<String, dynamic> json) => SchoolData(
      sch_id: (json['sch_id'] as num?)?.toInt(),
      sch_nm: json['sch_nm'] as String?,
      sch_short_nm: json['sch_short_nm'] as String?,
      is_active: (json['is_active'] as num?)?.toInt(),
      entry_date: json['entry_date'] as String?,
      entry_by: (json['entry_by'] as num?)?.toInt(),
      edit_date: json['edit_date'] as String?,
      edit_by: (json['edit_by'] as num?)?.toInt(),
      scroll_news_text: json['scroll_news_text'] as String?,
      def_msg_ids: json['def_msg_ids'] as String?,
      text_color: json['text_color'] as String?,
      bg_color: json['bg_color'] as String?,
      address: json['address'] as String?,
      contact_no: json['contact_no'] as String?,
      website: json['website'] as String?,
      email_id: json['email_id'] as String?,
      logo_img: json['logo_img'] as String?,
      session: json['session'] as String?,
      season: json['season'] as String?,
      mailemail_id: json['mailemail_id'] as String?,
      is_deleted: (json['is_deleted'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SchoolDataToJson(SchoolData instance) =>
    <String, dynamic>{
      'sch_id': instance.sch_id,
      'sch_nm': instance.sch_nm,
      'sch_short_nm': instance.sch_short_nm,
      'is_active': instance.is_active,
      'entry_date': instance.entry_date,
      'entry_by': instance.entry_by,
      'edit_date': instance.edit_date,
      'edit_by': instance.edit_by,
      'scroll_news_text': instance.scroll_news_text,
      'def_msg_ids': instance.def_msg_ids,
      'text_color': instance.text_color,
      'bg_color': instance.bg_color,
      'address': instance.address,
      'contact_no': instance.contact_no,
      'website': instance.website,
      'email_id': instance.email_id,
      'logo_img': instance.logo_img,
      'session': instance.session,
      'season': instance.season,
      'mailemail_id': instance.mailemail_id,
      'is_deleted': instance.is_deleted,
    };
