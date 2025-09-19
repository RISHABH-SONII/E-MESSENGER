// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_doc_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddDocResponse _$AddDocResponseFromJson(Map<String, dynamic> json) =>
    AddDocResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      imagename: json['imagename'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$AddDocResponseToJson(AddDocResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'imagename': instance.imagename,
      'url': instance.url,
    };
