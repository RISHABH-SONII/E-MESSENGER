// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'noticeBoard_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoticeBoardResponse _$NoticeBoardResponseFromJson(Map<String, dynamic> json) =>
    NoticeBoardResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NoticeBoardData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticeBoardResponseToJson(
        NoticeBoardResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

NoticeBoardData _$NoticeBoardDataFromJson(Map<String, dynamic> json) =>
    NoticeBoardData(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      document_type: json['document_type'] as String?,
      document_link: json['document_link'] as String?,
      thumbnails: json['thumbnails'] as String?,
    );

Map<String, dynamic> _$NoticeBoardDataToJson(NoticeBoardData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'document_type': instance.document_type,
      'document_link': instance.document_link,
      'thumbnails': instance.thumbnails,
    };
