import 'package:json_annotation/json_annotation.dart';

part 'update_fcm_response.g.dart';

@JsonSerializable()
class UpdateFcmTokenResponse {
  bool? status;
  String? message;
  Data? data;

  UpdateFcmTokenResponse({this.status, this.message, this.data});

  factory UpdateFcmTokenResponse.fromJson(Map<String, dynamic> json) => _$UpdateFcmTokenResponseFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateFcmTokenResponseToJson(this);
}

@JsonSerializable()
class Data {
  int? id;
  String? fcm_token;

  Data({this.id, this.fcm_token});
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
