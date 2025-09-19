import 'package:json_annotation/json_annotation.dart';

part 'seen_msg_response.g.dart';

@JsonSerializable()
class SeenMSgResponse {
  bool? status;
  String? message;

  SeenMSgResponse({this.status, this.message});
  factory SeenMSgResponse.fromJson(Map<String, dynamic> json) => _$SeenMSgResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SeenMSgResponseToJson(this);
}
