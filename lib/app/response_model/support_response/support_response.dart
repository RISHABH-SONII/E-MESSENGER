import 'package:json_annotation/json_annotation.dart';

part 'support_response.g.dart';

@JsonSerializable()
class SupportResponse {
  bool? status;
  String? message;
  SupportData? data;

  SupportResponse({this.status, this.message, this.data});
  factory SupportResponse.fromJson(Map<String, dynamic> json) => _$SupportResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SupportResponseToJson(this);
}

@JsonSerializable()
class SupportData {
  String? support_detail;
  String? term_condition;

  SupportData({this.support_detail, this.term_condition});
  factory SupportData.fromJson(Map<String, dynamic> json) => _$SupportDataFromJson(json);
  Map<String, dynamic> toJson() => _$SupportDataToJson(this);
}
