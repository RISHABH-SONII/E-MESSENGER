import 'package:json_annotation/json_annotation.dart';

part 'otp_response.g.dart';

@JsonSerializable()
class OtpResponse {
  bool? status;
  String? message;
  String? token;
  User? user;

  OtpResponse({this.status, this.message, this.token, this.user});

  factory OtpResponse.fromJson(Map<String, dynamic> json) => _$OtpResponseFromJson(json);
  Map<String, dynamic> toJson() => _$OtpResponseToJson(this);
}

@JsonSerializable()
class User {
  int? parents_id;
  String? mobile_no;
  String? scholar_no;
  String? scholar_dob;
  String? scholar_email;
  String? studentName;
  String? scholarType;
  String? otp;
  String? sch_short_nm;
  String? otpDatetime;
  int? isVerified;
  dynamic? verifiedDatetime;
  dynamic? ipAddress;
  dynamic? failAttempt;
  dynamic? failDatetime;
  dynamic? appToken;
  dynamic? isApp;
  int? registerbyMobile;
  String? fcmToken;
  String? mobileUuid;
  String? mobileInfo;
  String? mobilePlatform;
  String? lastVisitOn;
  int? isActive;
  String? activeDatetime;
  int? activeBy;
  dynamic? userAgent;
  String? appName;
  dynamic? appVercode;
  dynamic? manufacturer;
  dynamic? model;
  dynamic? version;
  dynamic? schIds;
  String? noticeMsg;

  User({this.parents_id, this.mobile_no, this.scholar_no, this.scholar_dob, this.scholar_email, this.studentName, this.scholarType, this.otp, this.sch_short_nm, this.otpDatetime, this.isVerified, this.verifiedDatetime, this.ipAddress, this.failAttempt, this.failDatetime, this.appToken, this.isApp, this.registerbyMobile, this.fcmToken, this.mobileUuid, this.mobileInfo, this.mobilePlatform, this.lastVisitOn, this.isActive, this.activeDatetime, this.activeBy, this.userAgent, this.appName, this.appVercode, this.manufacturer, this.model, this.version, this.schIds, this.noticeMsg});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
