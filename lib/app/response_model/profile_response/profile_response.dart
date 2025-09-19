import 'package:json_annotation/json_annotation.dart';

part 'profile_response.g.dart';

@JsonSerializable()
class ProfileResponse {
  bool? status;
  String? message;
  List<ProfileData>? data;
  List<SchoolData>? schools;

  ProfileResponse({this.status, this.message, this.data, this.schools});
  factory ProfileResponse.fromJson(Map<String, dynamic> json) => _$ProfileResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileResponseToJson(this);
}

@JsonSerializable()
class ProfileData {
  int? student_main_id;
  String? student_name;
  String? color;
  int? student_number;
  String? student_family_mobile_number;
  String? tab_active_by_mobile;
  int? tab_active_status;
  String? student_dob;
  String? student_email;
  String? scholar_type;
  String? sch_short_nm;
  String? noticeMsg;

  ProfileData({this.student_main_id, this.student_name, this.student_dob, this.student_email, this.scholar_type, this.color, this.student_number, this.student_family_mobile_number, this.tab_active_by_mobile, this.tab_active_status, this.sch_short_nm, this.noticeMsg});
  factory ProfileData.fromJson(Map<String, dynamic> json) => _$ProfileDataFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileDataToJson(this);
}

@JsonSerializable()
class SchoolData {
  int? sch_id;
  String? sch_nm;
  String? sch_short_nm;
  int? is_active;
  String? entry_date;
  int? entry_by;
  String? edit_date;
  int? edit_by;
  String? scroll_news_text;
  String? def_msg_ids;
  String? text_color;
  String? bg_color;
  String? address;
  String? contact_no;
  String? website;
  String? email_id;
  String? logo_img;
  String? session;
  String? season;
  String? mailemail_id;
  int? is_deleted;

  SchoolData({this.sch_id, this.sch_nm, this.sch_short_nm, this.is_active, this.entry_date, this.entry_by, this.edit_date, this.edit_by, this.scroll_news_text, this.def_msg_ids, this.text_color, this.bg_color, this.address, this.contact_no, this.website, this.email_id, this.logo_img, this.session, this.season, this.mailemail_id, this.is_deleted});
  factory SchoolData.fromJson(Map<String, dynamic> json) => _$SchoolDataFromJson(json);
  Map<String, dynamic> toJson() => _$SchoolDataToJson(this);
}
