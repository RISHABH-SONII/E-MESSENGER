import 'package:json_annotation/json_annotation.dart';

part 'add_doc_response.g.dart';

@JsonSerializable()
class AddDocResponse {
  String? status;
  String? message;
  String? imagename;
  String? url;

  AddDocResponse({this.status, this.message, this.imagename, this.url});

  factory AddDocResponse.fromJson(Map<String, dynamic> json) => _$AddDocResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AddDocResponseToJson(this);
}
