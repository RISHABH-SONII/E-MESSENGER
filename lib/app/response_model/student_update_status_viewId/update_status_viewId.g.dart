// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_status_viewId.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ViewIdUpdateStatusResponse _$ViewIdUpdateStatusResponseFromJson(
        Map<String, dynamic> json) =>
    ViewIdUpdateStatusResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ViewIdUpatedData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ViewIdUpdateStatusResponseToJson(
        ViewIdUpdateStatusResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

ViewIdUpatedData _$ViewIdUpatedDataFromJson(Map<String, dynamic> json) =>
    ViewIdUpatedData(
      student_main_id: (json['student_main_id'] as num?)?.toInt(),
      student_name: json['student_name'] as String?,
      color: json['color'] as String?,
      student_number: (json['student_number'] as num?)?.toInt(),
      student_family_mobile_number:
          json['student_family_mobile_number'] as String?,
      tab_active_by_mobile: json['tab_active_by_mobile'] as String?,
      tab_active_status: (json['tab_active_status'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ViewIdUpatedDataToJson(ViewIdUpatedData instance) =>
    <String, dynamic>{
      'student_main_id': instance.student_main_id,
      'student_name': instance.student_name,
      'color': instance.color,
      'student_number': instance.student_number,
      'student_family_mobile_number': instance.student_family_mobile_number,
      'tab_active_by_mobile': instance.tab_active_by_mobile,
      'tab_active_status': instance.tab_active_status,
    };
