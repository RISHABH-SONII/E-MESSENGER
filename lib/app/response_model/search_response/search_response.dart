
import 'package:json_annotation/json_annotation.dart';
part 'search_response.g.dart';
@JsonSerializable()
class SearchResponse {
  bool? status;
  int? length;
  String? message;
  List<SearchData>? data;

  SearchResponse({this.status, this.length, this.message, this.data});
  factory SearchResponse.fromJson(Map<String, dynamic> json) => _$SearchResponseFromJson(json);
  Map<String, dynamic> toJson() => _$SearchResponseToJson(this);

}

@JsonSerializable()
class SearchData {
  int? sended_msg_id;
  int? msg_id;
  String? mobile_no;
  String? sch_short_nm;
  String? scholar_no;
  String? sended_date;
  int? sended_by;
  dynamic? is_seen;
  dynamic? seen_on;
  dynamic? is_starred;
  dynamic? starred_on;
  dynamic? is_reply_done;
  dynamic? reply_on;
  int? is_fcm_sended;
  int? admission_id;
  int? class_subject_videos_id;
  int? class_id;
  int? subject_id;
  MsgMst? msg_mst;
  Student? student;


  SearchData(
      {this.sended_msg_id,
        this.msg_id,
        this.mobile_no,
        this.sch_short_nm,
        this.scholar_no,
        this.sended_date,
        this.sended_by,
        this.is_seen,
        this.seen_on,
        this.is_starred,
        this.starred_on,
        this.is_reply_done,
        this.reply_on,
        this.is_fcm_sended,
        this.admission_id,
        this.class_subject_videos_id,
        this.class_id,
        this.subject_id,
        this.msg_mst,
        this.student});
  factory SearchData.fromJson(Map<String, dynamic> json) => _$SearchDataFromJson(json);
  Map<String, dynamic> toJson() => _$SearchDataToJson(this);


}

@JsonSerializable()
class MsgMst {
  int? msg_id;
  String? subject_text;
  String? show_upto;
  int? msg_priority;
  int? msg_sgroup_id;
  int? is_reply_type;
  int? is_reply_required_any;
  int? is_active;
  dynamic? entry_date;
  int? entry_by;
  dynamic? edit_date;
  dynamic? edit_by;
  String? school_id;
  String? createdAt;

  MsgMst(
      {this.msg_id,
        this.subject_text,
        this.show_upto,
        this.msg_priority,
        this.msg_sgroup_id,
        this.is_reply_type,
        this.is_reply_required_any,
        this.is_active,
        this.entry_date,
        this.entry_by,
        this.edit_date,
        this.edit_by,
        this.school_id,
        this.createdAt});

  factory MsgMst.fromJson(Map<String, dynamic> json) => _$MsgMstFromJson(json);
  Map<String, dynamic> toJson() => _$MsgMstToJson(this);

}
@JsonSerializable()
class Student {
  int? student_main_id;
  String? student_name;
  String? color;
  int? student_number;
  String? student_family_mobile_number;
  dynamic? tab_active_by_mobile;
  int? tab_active_status;

  Student(
      {this.student_main_id,
        this.student_name,
        this.color,
        this.student_number,
        this.student_family_mobile_number,
        this.tab_active_by_mobile,
        this.tab_active_status});
  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);
  Map<String, dynamic> toJson() => _$StudentToJson(this);


}