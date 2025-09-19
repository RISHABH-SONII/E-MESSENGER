import 'package:json_annotation/json_annotation.dart';

part 'update_status_viewId.g.dart';

@JsonSerializable()
class ViewIdUpdateStatusResponse {
  bool? status;
  String? message;
  ViewIdUpatedData? data;

  ViewIdUpdateStatusResponse({this.status, this.message, this.data});
  factory ViewIdUpdateStatusResponse.fromJson(Map<String, dynamic> json) => _$ViewIdUpdateStatusResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ViewIdUpdateStatusResponseToJson(this);
}

@JsonSerializable()
class ViewIdUpatedData {
  int? student_main_id;
  String? student_name;
  String? color;
  int? student_number;
  String? student_family_mobile_number;
  String? tab_active_by_mobile;
  int? tab_active_status;

  ViewIdUpatedData({this.student_main_id, this.student_name, this.color, this.student_number, this.student_family_mobile_number, this.tab_active_by_mobile, this.tab_active_status});
  factory ViewIdUpatedData.fromJson(Map<String, dynamic> json) => _$ViewIdUpatedDataFromJson(json);
  Map<String, dynamic> toJson() => _$ViewIdUpatedDataToJson(this);
}
