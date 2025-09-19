// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_msg_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WelcomeMsgResponse _$WelcomeMsgResponseFromJson(Map<String, dynamic> json) =>
    WelcomeMsgResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : HomeWelcomeMsgData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WelcomeMsgResponseToJson(WelcomeMsgResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

HomeWelcomeMsgData _$HomeWelcomeMsgDataFromJson(Map<String, dynamic> json) =>
    HomeWelcomeMsgData(
      categoryDetail: (json['categoryDetail'] as List<dynamic>?)
          ?.map((e) => CategoryDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      appScrollerMsg: (json['appScrollerMsg'] as List<dynamic>?)
          ?.map((e) => AppScrollerMsg.fromJson(e as Map<String, dynamic>))
          .toList(),
      welcomeMsg: (json['welcomeMsg'] as List<dynamic>?)
          ?.map((e) => WelcomeMsg.fromJson(e as Map<String, dynamic>))
          .toList(),
      noticeMsg: (json['noticeMsg'] as List<dynamic>?)
          ?.map((e) => NoticeMsg.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HomeWelcomeMsgDataToJson(HomeWelcomeMsgData instance) =>
    <String, dynamic>{
      'categoryDetail': instance.categoryDetail,
      'appScrollerMsg': instance.appScrollerMsg,
      'welcomeMsg': instance.welcomeMsg,
      'noticeMsg': instance.noticeMsg,
    };

CategoryDetail _$CategoryDetailFromJson(Map<String, dynamic> json) =>
    CategoryDetail(
      categoryid: (json['categoryid'] as num?)?.toInt(),
      title: json['title'] as String?,
    );

Map<String, dynamic> _$CategoryDetailToJson(CategoryDetail instance) =>
    <String, dynamic>{
      'categoryid': instance.categoryid,
      'title': instance.title,
    };

AppScrollerMsg _$AppScrollerMsgFromJson(Map<String, dynamic> json) =>
    AppScrollerMsg(
      scroller_id: (json['scroller_id'] as num?)?.toInt(),
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$AppScrollerMsgToJson(AppScrollerMsg instance) =>
    <String, dynamic>{
      'scroller_id': instance.scroller_id,
      'detail': instance.detail,
    };

WelcomeMsg _$WelcomeMsgFromJson(Map<String, dynamic> json) => WelcomeMsg(
      welcome_id: (json['welcome_id'] as num?)?.toInt(),
      detail: json['detail'] as String?,
    );

Map<String, dynamic> _$WelcomeMsgToJson(WelcomeMsg instance) =>
    <String, dynamic>{
      'welcome_id': instance.welcome_id,
      'detail': instance.detail,
    };

NoticeMsg _$NoticeMsgFromJson(Map<String, dynamic> json) => NoticeMsg(
      parentsId: (json['parentsId'] as num?)?.toInt(),
      mobileNo: json['mobileNo'] as String?,
      scholar_no: json['scholar_no'] as String?,
      scholar_dob: json['scholar_dob'] as String?,
      scholar_email: json['scholar_email'] as String?,
      studentName: json['studentName'] as String?,
      scholarType: json['scholarType'] as String?,
      otp: json['otp'] as String?,
      schShortNm: json['schShortNm'] as String?,
      otpDatetime: json['otpDatetime'] as String?,
      isVerified: (json['isVerified'] as num?)?.toInt(),
      verifiedDatetime: json['verifiedDatetime'],
      ipAddress: json['ipAddress'],
      failAttempt: json['failAttempt'],
      failDatetime: json['failDatetime'],
      appToken: json['appToken'],
      isApp: json['isApp'],
      registerbyMobile: (json['registerbyMobile'] as num?)?.toInt(),
      fcmToken: json['fcmToken'] as String?,
      mobileUuid: json['mobileUuid'] as String?,
      mobileInfo: json['mobileInfo'] as String?,
      mobilePlatform: json['mobilePlatform'] as String?,
      lastVisitOn: json['lastVisitOn'] as String?,
      isActive: (json['isActive'] as num?)?.toInt(),
      activeDatetime: json['activeDatetime'] as String?,
      activeBy: (json['activeBy'] as num?)?.toInt(),
      userAgent: json['userAgent'],
      appName: json['appName'] as String?,
      appVercode: json['appVercode'],
      manufacturer: json['manufacturer'],
      model: json['model'],
      version: json['version'],
      schIds: json['schIds'],
      noticeMsg: json['noticeMsg'] as String?,
    );

Map<String, dynamic> _$NoticeMsgToJson(NoticeMsg instance) => <String, dynamic>{
      'parentsId': instance.parentsId,
      'mobileNo': instance.mobileNo,
      'scholar_no': instance.scholar_no,
      'scholar_dob': instance.scholar_dob,
      'scholar_email': instance.scholar_email,
      'studentName': instance.studentName,
      'scholarType': instance.scholarType,
      'otp': instance.otp,
      'schShortNm': instance.schShortNm,
      'otpDatetime': instance.otpDatetime,
      'isVerified': instance.isVerified,
      'verifiedDatetime': instance.verifiedDatetime,
      'ipAddress': instance.ipAddress,
      'failAttempt': instance.failAttempt,
      'failDatetime': instance.failDatetime,
      'appToken': instance.appToken,
      'isApp': instance.isApp,
      'registerbyMobile': instance.registerbyMobile,
      'fcmToken': instance.fcmToken,
      'mobileUuid': instance.mobileUuid,
      'mobileInfo': instance.mobileInfo,
      'mobilePlatform': instance.mobilePlatform,
      'lastVisitOn': instance.lastVisitOn,
      'isActive': instance.isActive,
      'activeDatetime': instance.activeDatetime,
      'activeBy': instance.activeBy,
      'userAgent': instance.userAgent,
      'appName': instance.appName,
      'appVercode': instance.appVercode,
      'manufacturer': instance.manufacturer,
      'model': instance.model,
      'version': instance.version,
      'schIds': instance.schIds,
      'noticeMsg': instance.noticeMsg,
    };
