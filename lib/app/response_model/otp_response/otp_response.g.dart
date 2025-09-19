// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OtpResponse _$OtpResponseFromJson(Map<String, dynamic> json) => OtpResponse(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      token: json['token'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OtpResponseToJson(OtpResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'token': instance.token,
      'user': instance.user,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      parents_id: (json['parents_id'] as num?)?.toInt(),
      mobile_no: json['mobile_no'] as String?,
      scholar_no: json['scholar_no'] as String?,
      scholar_dob: json['scholar_dob'] as String?,
      scholar_email: json['scholar_email'] as String?,
      studentName: json['studentName'] as String?,
      scholarType: json['scholarType'] as String?,
      otp: json['otp'] as String?,
      sch_short_nm: json['sch_short_nm'] as String?,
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

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'parents_id': instance.parents_id,
      'mobile_no': instance.mobile_no,
      'scholar_no': instance.scholar_no,
      'scholar_dob': instance.scholar_dob,
      'scholar_email': instance.scholar_email,
      'studentName': instance.studentName,
      'scholarType': instance.scholarType,
      'otp': instance.otp,
      'sch_short_nm': instance.sch_short_nm,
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
