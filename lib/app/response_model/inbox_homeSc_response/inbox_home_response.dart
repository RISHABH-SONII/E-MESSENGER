// import 'package:json_annotation/json_annotation.dart';
//
// part 'inbox_home_response.g.dart';
//
// @JsonSerializable()
// class InboxResponse {
//   bool? status;
//   int? length;
//   List<InboxData>? data;
//
//   InboxResponse({this.status, this.length, this.data});
//   factory InboxResponse.fromJson(Map<String, dynamic> json) =>
//       _$InboxResponseFromJson(json);
//   Map<String, dynamic> toJson() => _$InboxResponseToJson(this);
// }
//
// @JsonSerializable()
// class InboxData {
//   int? sended_msg_id;
//   int? msg_id;
//   String? chat_type;
//   String? mobile_no;
//   dynamic? sch_short_nm;
//   String? scholar_no;
//   String? sended_date;
//   int? sended_by;
//   int? is_seen;
//   String? seen_on;
//   int? is_starred;
//   String? starred_on;
//   dynamic? is_reply_done;
//   dynamic? reply_on;
//   int? is_fcm_sended;
//   int? admission_id;
//   int? class_subject_videos_id;
//   int? class_id;
//   int? subject_id;
//   MsgMst? msg_mst;
//   Student? student;
//
//   InboxData({
//     this.sended_msg_id,
//     this.msg_id,
//     this.mobile_no,
//     this.sch_short_nm,
//     this.scholar_no,
//     this.sended_date,
//     this.sended_by,
//     this.is_seen,
//     this.seen_on,
//     this.is_starred,
//     this.starred_on,
//     this.is_reply_done,
//     this.reply_on,
//     this.is_fcm_sended,
//     this.admission_id,
//     this.class_subject_videos_id,
//     this.class_id,
//     this.subject_id,
//     this.msg_mst,
//     this.student,
//   });
//
//   factory InboxData.fromJson(Map<String, dynamic> json) => _$InboxDataFromJson(json);
//   Map<String, dynamic> toJson() => _$InboxDataToJson(this);
// }
//
// @JsonSerializable()
// class MsgMst {
//   int? msg_id;
//   String? msg_chat_type;
//   List<FiveMobileNumber>? five_mobile_number;
//   String? subject_text;
//   String? show_upto;
//   int? msg_priority;
//   int? msg_sgroup_id;
//   int? is_reply_type;
//   int? is_reply_required_any;
//   int? is_active;
//   dynamic? entry_date;
//   int? entry_by;
//   dynamic? edit_date;
//   dynamic? edit_by;
//   String? school_id;
//   String? createdAt;
//
//   MsgMst(
//       {this.msg_id,
//       this.msg_chat_type,
//       this.five_mobile_number,
//       this.subject_text,
//       this.show_upto,
//       this.msg_priority,
//       this.msg_sgroup_id,
//       this.is_reply_type,
//       this.is_reply_required_any,
//       this.is_active,
//       this.entry_date,
//       this.entry_by,
//       this.edit_date,
//       this.edit_by,
//       this.school_id,
//       this.createdAt});
//
//   factory MsgMst.fromJson(Map<String, dynamic> json) => _$MsgMstFromJson(json);
//   Map<String, dynamic> toJson() => _$MsgMstToJson(this);
// }
//
// @JsonSerializable()
// class Student {
//   int? student_main_id;
//   String? student_name;
//   String? student_dob;
//   String? student_email;
//   String? scholar_type;
//   String? color;
//   int? student_number;
//   String? student_family_mobile_number;
//   dynamic? tab_active_by_mobile;
//   int? tab_active_status;
//
//   Student(
//       {this.student_main_id,
//       this.student_name,
//       this.student_dob,
//       this.student_email,
//       this.scholar_type,
//       this.color,
//       this.student_number,
//       this.student_family_mobile_number,
//       this.tab_active_by_mobile,
//       this.tab_active_status});
//
//   factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);
//   Map<String, dynamic> toJson() => _$StudentToJson(this);
// }
//
// @JsonSerializable()
// class FiveMobileNumber {
//   int? student_main_id;
//   int? mobile_no;
//
//   FiveMobileNumber({this.student_main_id, this.mobile_no});
//   factory FiveMobileNumber.fromJson(Map<String, dynamic> json) =>
//       _$FiveMobileNumberFromJson(json);
//   Map<String, dynamic> toJson() => _$FiveMobileNumberToJson(this);
// }
import 'package:json_annotation/json_annotation.dart';

part 'inbox_home_response.g.dart';

@JsonSerializable(explicitToJson: true)
class InboxResponse {
  bool? status;
  int? test;
  int? length;
  List<Data>? data;
  List<int>? scholarNumbers;

  InboxResponse({this.status, this.test, this.length, this.data, this.scholarNumbers});

  factory InboxResponse.fromJson(Map<String, dynamic> json) =>
      _$InboxResponseFromJson(json);
  Map<String, dynamic> toJson() => _$InboxResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Data {
  @JsonKey(name: 'msg_group_id')
  int? msgGroupId;

  @JsonKey(name: 'msg_group_name')
  String? msgGroupName;

  List<Subgroups>? subgroups;

  Data({this.msgGroupId, this.msgGroupName, this.subgroups});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Subgroups {
  @JsonKey(name: 'msg_sgroup_id')
  int? msgSgroupId;

  @JsonKey(name: 'msg_sgroup_name')
  String? msgSgroupName;

  List<Messages>? messages;

  Subgroups({this.msgSgroupId, this.msgSgroupName, this.messages});

  factory Subgroups.fromJson(Map<String, dynamic> json) => _$SubgroupsFromJson(json);
  Map<String, dynamic> toJson() => _$SubgroupsToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Messages {
  @JsonKey(name: 'sended_msg_id')
  int? sendedMsgId;
  @JsonKey(name: 'msg_id')
  int? msgId;
  @JsonKey(name: 'mobile_no')
  String? mobileNo;
  @JsonKey(name: 'sch_short_nm')
  String? schShortNm;
  @JsonKey(name: 'scholar_no')
  String? scholarNo;
  @JsonKey(name: 'sended_date')
  String? sendedDate;
  @JsonKey(name: 'sended_by')
  int? sendedBy;
  @JsonKey(name: 'is_seen')
  int? isSeen;
  @JsonKey(name: 'seen_on')
  String? seenOn;
  @JsonKey(name: 'is_starred')
  int? isStarred;
  @JsonKey(name: 'starred_on')
  String? starredOn;
  @JsonKey(name: 'is_reply_done')
  int? isReplyDone;
  @JsonKey(name: 'reply_on')
  String? replyOn;
  @JsonKey(name: 'is_fcm_sended')
  int? isFcmSended;
  @JsonKey(name: 'admission_id')
  int? admissionId;
  @JsonKey(name: 'class_subject_videos_id')
  int? classSubjectVideosId;
  @JsonKey(name: 'class_id')
  int? classId;
  @JsonKey(name: 'subject_id')
  int? subjectId;

  @JsonKey(name: 'msg_mst')
  MsgMst? msgMst;
  Student? student;

  Messages(
      {this.sendedMsgId,
      this.msgId,
      this.mobileNo,
      this.schShortNm,
      this.scholarNo,
      this.sendedDate,
      this.sendedBy,
      this.isSeen,
      this.seenOn,
      this.isStarred,
      this.starredOn,
      this.isReplyDone,
      this.replyOn,
      this.isFcmSended,
      this.admissionId,
      this.classSubjectVideosId,
      this.classId,
      this.subjectId,
      this.msgMst,
      this.student});

  factory Messages.fromJson(Map<String, dynamic> json) => _$MessagesFromJson(json);
  Map<String, dynamic> toJson() => _$MessagesToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MsgMst {
  @JsonKey(name: 'msg_id')
  int? msgId;
  @JsonKey(name: 'msg_chat_type')
  String? msgChatType;
  @JsonKey(name: 'five_mobile_number')
  List<FiveMobileNumber>? fiveMobileNumber;
  @JsonKey(name: 'subject_text')
  String? subjectText;
  @JsonKey(name: 'show_upto')
  String? showUpto;
  @JsonKey(name: 'msg_priority')
  int? msgPriority;
  @JsonKey(name: 'msg_sgroup_id')
  int? msgSgroupId;
  @JsonKey(name: 'is_reply_type')
  int? isReplyType;
  @JsonKey(name: 'is_reply_required_any')
  int? isReplyRequiredAny;
  @JsonKey(name: 'is_active')
  int? isActive;
  @JsonKey(name: 'entry_date')
  String? entryDate;
  @JsonKey(name: 'entry_by')
  int? entryBy;
  @JsonKey(name: 'edit_date')
  String? editDate;
  @JsonKey(name: 'edit_by')
  int? editBy;
  @JsonKey(name: 'school_id')
  String? schoolId;
  @JsonKey(name: 'no_of_recipients')
  int? noOfRecipients;
  int? seen;
  int? respond;
  String? createdAt;
  Subgroup? subgroup;

  MsgMst(
      {this.msgId,
      this.msgChatType,
      this.fiveMobileNumber,
      this.subjectText,
      this.showUpto,
      this.msgPriority,
      this.msgSgroupId,
      this.isReplyType,
      this.isReplyRequiredAny,
      this.isActive,
      this.entryDate,
      this.entryBy,
      this.editDate,
      this.editBy,
      this.schoolId,
      this.noOfRecipients,
      this.seen,
      this.respond,
      this.createdAt,
      this.subgroup});

  factory MsgMst.fromJson(Map<String, dynamic> json) => _$MsgMstFromJson(json);
  Map<String, dynamic> toJson() => _$MsgMstToJson(this);
}

@JsonSerializable()
class FiveMobileNumber {
  @JsonKey(name: 'student_main_id')
  int? studentMainId;
  @JsonKey(name: 'mobile_no')
  int? mobileNo;

  FiveMobileNumber({this.studentMainId, this.mobileNo});

  factory FiveMobileNumber.fromJson(Map<String, dynamic> json) =>
      _$FiveMobileNumberFromJson(json);
  Map<String, dynamic> toJson() => _$FiveMobileNumberToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Subgroup {
  @JsonKey(name: 'msg_sgroup_id')
  int? msgSgroupId;
  @JsonKey(name: 'msg_sgroup_name')
  String? msgSgroupName;
  @JsonKey(name: 'is_active')
  int? isActive;
  @JsonKey(name: 'added_date')
  String? addedDate;
  @JsonKey(name: 'added_user_id')
  int? addedUserId;
  @JsonKey(name: 'edited_date')
  String? editedDate;
  @JsonKey(name: 'edited_user_id')
  int? editedUserId;
  @JsonKey(name: 'msg_group_id')
  int? msgGroupId;
  String? createdAt;
  String? updatedAt;
  @JsonKey(name: 'is_deleted')
  int? isDeleted;
  Group? group;

  Subgroup(
      {this.msgSgroupId,
      this.msgSgroupName,
      this.isActive,
      this.addedDate,
      this.addedUserId,
      this.editedDate,
      this.editedUserId,
      this.msgGroupId,
      this.createdAt,
      this.updatedAt,
      this.isDeleted,
      this.group});

  factory Subgroup.fromJson(Map<String, dynamic> json) => _$SubgroupFromJson(json);
  Map<String, dynamic> toJson() => _$SubgroupToJson(this);
}

@JsonSerializable()
class Group {
  @JsonKey(name: 'msg_group_id')
  int? msgGroupId;
  @JsonKey(name: 'msg_group_name')
  String? msgGroupName;
  @JsonKey(name: 'is_active')
  int? isActive;
  @JsonKey(name: 'added_date')
  String? addedDate;
  @JsonKey(name: 'added_user_id')
  int? addedUserId;
  @JsonKey(name: 'edited_date')
  String? editedDate;
  @JsonKey(name: 'edited_user_id')
  int? editedUserId;
  @JsonKey(name: 'is_deleted')
  int? isDeleted;

  Group(
      {this.msgGroupId,
      this.msgGroupName,
      this.isActive,
      this.addedDate,
      this.addedUserId,
      this.editedDate,
      this.editedUserId,
      this.isDeleted});

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);
  Map<String, dynamic> toJson() => _$GroupToJson(this);
}

@JsonSerializable()
class Student {
  @JsonKey(name: 'student_main_id')
  int? studentMainId;
  @JsonKey(name: 'student_name')
  String? studentName;
  @JsonKey(name: 'student_dob')
  String? studentDob;
  @JsonKey(name: 'student_email')
  String? studentEmail;
  @JsonKey(name: 'scholar_type')
  String? scholarType;
  String? color;
  @JsonKey(name: 'student_number')
  int? studentNumber;
  @JsonKey(name: 'student_family_mobile_number')
  String? studentFamilyMobileNumber;
  @JsonKey(name: 'tab_active_by_mobile')
  String? tabActiveByMobile;
  @JsonKey(name: 'tab_active_status')
  int? tabActiveStatus;
  @JsonKey(name: 'sch_short_nm')
  String? schShortNm;
  String? noticeMsg;
  String? remark;
  @JsonKey(name: 'is_active')
  int? isActive;

  Student(
      {this.studentMainId,
      this.studentName,
      this.studentDob,
      this.studentEmail,
      this.scholarType,
      this.color,
      this.studentNumber,
      this.studentFamilyMobileNumber,
      this.tabActiveByMobile,
      this.tabActiveStatus,
      this.schShortNm,
      this.noticeMsg,
      this.remark,
      this.isActive});

  factory Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);
  Map<String, dynamic> toJson() => _$StudentToJson(this);
}
