import 'package:json_annotation/json_annotation.dart';

part 'add_image_response.g.dart';

@JsonSerializable()
class AddImageResponse {
  String? status;
  String? message;
  String? imagename;
  String? url;

  AddImageResponse({this.status, this.message, this.imagename, this.url});

  factory AddImageResponse.fromJson(Map<String, dynamic> json) => _$AddImageResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AddImageResponseToJson(this);
}
