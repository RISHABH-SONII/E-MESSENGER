// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seen_msg_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeenMSgResponse _$SeenMSgResponseFromJson(Map<String, dynamic> json) =>
    SeenMSgResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$SeenMSgResponseToJson(SeenMSgResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
    };
