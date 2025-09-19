// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fee_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeeResponse _$FeeResponseFromJson(Map<String, dynamic> json) => FeeResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FeeData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FeeResponseToJson(FeeResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

FeeData _$FeeDataFromJson(Map<String, dynamic> json) => FeeData(
      fees_display_id: (json['fees_display_id'] as num?)?.toInt(),
      scholar_no: (json['scholar_no'] as num?)?.toInt(),
      session_detail: json['session_detail'] as String?,
      term: (json['term'] as num?)?.toInt(),
      outstandingfees: (json['outstandingfees'] as num?)?.toInt(),
      duedate: json['duedate'] as String?,
      feesstatus: (json['feesstatus'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      student: json['student'] == null
          ? null
          : Student.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FeeDataToJson(FeeData instance) => <String, dynamic>{
      'fees_display_id': instance.fees_display_id,
      'scholar_no': instance.scholar_no,
      'session_detail': instance.session_detail,
      'term': instance.term,
      'outstandingfees': instance.outstandingfees,
      'duedate': instance.duedate,
      'feesstatus': instance.feesstatus,
      'createdAt': instance.createdAt,
      'student': instance.student,
    };

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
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
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'student_dob': instance.student_dob,
      'student_email': instance.student_email,
      'scholar_type': instance.scholar_type,
      'color': instance.color,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
      'tab_active_by_mobile': instance.tab_active_by_mobile,
      'tab_active_status': instance.tab_active_status,
    };
