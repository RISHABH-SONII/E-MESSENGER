import 'package:json_annotation/json_annotation.dart';

part 'support_send_response.g.dart';

@JsonSerializable()
class SupportSendResponse {
  int? id;
  String? student_id;
  String? description;
  int? status;
  String? remark;
  String? added_date;

  SupportSendResponse({this.id, this.student_id, this.description, this.status, this.remark, this.added_date});
  factory SupportSendResponse.fromJson(Map<String, dynamic> json) => _$SupportSendResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SupportSendResponseToJson(this);
}
