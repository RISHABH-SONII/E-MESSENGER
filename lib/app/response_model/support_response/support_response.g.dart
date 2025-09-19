// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportResponse _$SupportResponseFromJson(Map<String, dynamic> json) =>
    SupportResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : SupportData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SupportResponseToJson(SupportResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

SupportData _$SupportDataFromJson(Map<String, dynamic> json) => SupportData(
      support_detail: json['support_detail'] as String?,
      term_condition: json['term_condition'] as String?,
    );

Map<String, dynamic> _$SupportDataToJson(SupportData instance) =>
    <String, dynamic>{
      'support_detail': instance.support_detail,
      'term_condition': instance.term_condition,
    };
