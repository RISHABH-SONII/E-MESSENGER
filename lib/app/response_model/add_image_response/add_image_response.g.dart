// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_image_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddImageResponse _$AddImageResponseFromJson(Map<String, dynamic> json) =>
    AddImageResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      imagename: json['imagename'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$AddImageResponseToJson(AddImageResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'imagename': instance.imagename,
      'url': instance.url,
    };
