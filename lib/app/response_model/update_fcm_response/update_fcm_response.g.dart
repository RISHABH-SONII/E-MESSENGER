// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_fcm_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateFcmTokenResponse _$UpdateFcmTokenResponseFromJson(
        Map<String, dynamic> json) =>
    UpdateFcmTokenResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateFcmTokenResponseToJson(
        UpdateFcmTokenResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      id: (json['id'] as num?)?.toInt(),
      fcm_token: json['fcm_token'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'id': instance.id,
      'fcm_token': instance.fcm_token,
    };
