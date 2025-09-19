import 'package:json_annotation/json_annotation.dart';

part 'welcome_msg_response.g.dart';

@JsonSerializable()
class WelcomeMsgResponse {
  bool? status;
  String? message;
  HomeWelcomeMsgData? data;

  WelcomeMsgResponse({this.status, this.message, this.data});
  factory WelcomeMsgResponse.fromJson(Map<String, dynamic> json) => _$WelcomeMsgResponseFromJson(json);
  Map<String, dynamic> toJson() => _$WelcomeMsgResponseToJson(this);
}

@JsonSerializable()
class HomeWelcomeMsgData {
  List<CategoryDetail>? categoryDetail;
  List<AppScrollerMsg>? appScrollerMsg;
  List<WelcomeMsg>? welcomeMsg;
  List<NoticeMsg>? noticeMsg;

  HomeWelcomeMsgData({this.categoryDetail, this.appScrollerMsg, this.welcomeMsg, this.noticeMsg});
  factory HomeWelcomeMsgData.fromJson(Map<String, dynamic> json) => _$HomeWelcomeMsgDataFromJson(json);
  Map<String, dynamic> toJson() => _$HomeWelcomeMsgDataToJson(this);
}

@JsonSerializable()
class CategoryDetail {
  int? categoryid;
  String? title;

  CategoryDetail({this.categoryid, this.title});
  factory CategoryDetail.fromJson(Map<String, dynamic> json) => _$CategoryDetailFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryDetailToJson(this);
}

@JsonSerializable()
class AppScrollerMsg {
  int? scroller_id;
  String? detail;

  AppScrollerMsg({this.scroller_id, this.detail});
  factory AppScrollerMsg.fromJson(Map<String, dynamic> json) => _$AppScrollerMsgFromJson(json);
  Map<String, dynamic> toJson() => _$AppScrollerMsgToJson(this);
}

@JsonSerializable()
class WelcomeMsg {
  int? welcome_id;
  String? detail;

  WelcomeMsg({this.welcome_id, this.detail});
  factory WelcomeMsg.fromJson(Map<String, dynamic> json) => _$WelcomeMsgFromJson(json);
  Map<String, dynamic> toJson() => _$WelcomeMsgToJson(this);
}

@JsonSerializable()
class NoticeMsg {
  int? parentsId;
  String? mobileNo;
  String? scholar_no;
  String? scholar_dob;
  String? scholar_email;
  String? studentName;
  String? scholarType;
  String? otp;
  String? schShortNm;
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

  NoticeMsg({this.parentsId, this.mobileNo, this.scholar_no, this.scholar_dob, this.scholar_email, this.studentName, this.scholarType, this.otp, this.schShortNm, this.otpDatetime, this.isVerified, this.verifiedDatetime, this.ipAddress, this.failAttempt, this.failDatetime, this.appToken, this.isApp, this.registerbyMobile, this.fcmToken, this.mobileUuid, this.mobileInfo, this.mobilePlatform, this.lastVisitOn, this.isActive, this.activeDatetime, this.activeBy, this.userAgent, this.appName, this.appVercode, this.manufacturer, this.model, this.version, this.schIds, this.noticeMsg});
  factory NoticeMsg.fromJson(Map<String, dynamic> json) => _$NoticeMsgFromJson(json);
  Map<String, dynamic> toJson() => _$NoticeMsgToJson(this);
}
