import 'package:json_annotation/json_annotation.dart';

part 'fee_response.g.dart';

@JsonSerializable()
class FeeResponse {
  bool? status;
  String? message;
  List<FeeData>? data;

  FeeResponse({this.status, this.message, this.data});
  factory FeeResponse.fromJson(Map<String, dynamic> json) => _$FeeResponseFromJson(json);
  Map<String, dynamic> toJson() => _$FeeResponseToJson(this);
}

@JsonSerializable()
class FeeData {
  int? fees_display_id;
  int? scholar_no;
  String? session_detail;
  int? term;
  int? outstandingfees;
  String? duedate;
  int? feesstatus;
  String? createdAt;
  Student? student;

  FeeData({this.fees_display_id, this.scholar_no, this.session_detail, this.term, this.outstandingfees, this.duedate, this.feesstatus, this.createdAt, this.student});
  factory FeeData.fromJson(Map<String, dynamic> json) => _$FeeDataFromJson(json);
  Map<String, dynamic> toJson() => _$FeeDataToJson(this);
}

@JsonSerializable()
class Student {
  int? student_main_id;
  String? student_name;
  String? student_dob;
  String? student_email;
  String? scholar_type;
  String? color;
  int? student_number;
  String? student_family_mobile_number;
  String? tab_active_by_mobile;
  int? tab_active_status;

  Student({this.student_main_id, this.student_name, this.student_dob, this.student_email, this.scholar_type, this.color, this.student_number, this.student_family_mobile_number, this.tab_active_by_mobile, this.tab_active_status});
  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);
  Map<String, dynamic> toJson() => _$StudentToJson(this);
}
