// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inbox_home_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InboxResponse _$InboxResponseFromJson(Map<String, dynamic> json) =>
    InboxResponse(
      status: json['status'] as bool?,
      test: (json['test'] as num?)?.toInt(),
      length: (json['length'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Data.fromJson(e as Map<String, dynamic>))
          .toList(),
      scholarNumbers: (json['scholarNumbers'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$InboxResponseToJson(InboxResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'test': instance.test,
      'length': instance.length,
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'scholarNumbers': instance.scholarNumbers,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      msgGroupId: (json['msg_group_id'] as num?)?.toInt(),
      msgGroupName: json['msg_group_name'] as String?,
      subgroups: (json['subgroups'] as List<dynamic>?)
          ?.map((e) => Subgroups.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'msg_group_id': instance.msgGroupId,
      'msg_group_name': instance.msgGroupName,
      'subgroups': instance.subgroups?.map((e) => e.toJson()).toList(),
    };

Subgroups _$SubgroupsFromJson(Map<String, dynamic> json) => Subgroups(
      msgSgroupId: (json['msg_sgroup_id'] as num?)?.toInt(),
      msgSgroupName: json['msg_sgroup_name'] as String?,
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => Messages.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SubgroupsToJson(Subgroups instance) => <String, dynamic>{
      'msg_sgroup_id': instance.msgSgroupId,
      'msg_sgroup_name': instance.msgSgroupName,
      'messages': instance.messages?.map((e) => e.toJson()).toList(),
    };

Messages _$MessagesFromJson(Map<String, dynamic> json) => Messages(
      sendedMsgId: (json['sended_msg_id'] as num?)?.toInt(),
      msgId: (json['msg_id'] as num?)?.toInt(),
      mobileNo: json['mobile_no'] as String?,
      schShortNm: json['sch_short_nm'] as String?,
      scholarNo: json['scholar_no'] as String?,
      sendedDate: json['sended_date'] as String?,
      sendedBy: (json['sended_by'] as num?)?.toInt(),
      isSeen: (json['is_seen'] as num?)?.toInt(),
      seenOn: json['seen_on'] as String?,
      isStarred: (json['is_starred'] as num?)?.toInt(),
      starredOn: json['starred_on'] as String?,
      isReplyDone: (json['is_reply_done'] as num?)?.toInt(),
      replyOn: json['reply_on'] as String?,
      isFcmSended: (json['is_fcm_sended'] as num?)?.toInt(),
      admissionId: (json['admission_id'] as num?)?.toInt(),
      classSubjectVideosId: (json['class_subject_videos_id'] as num?)?.toInt(),
      classId: (json['class_id'] as num?)?.toInt(),
      subjectId: (json['subject_id'] as num?)?.toInt(),
      msgMst: json['msg_mst'] == null
          ? null
          : MsgMst.fromJson(json['msg_mst'] as Map<String, dynamic>),
      student: json['student'] == null
          ? null
          : Student.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MessagesToJson(Messages instance) => <String, dynamic>{
      'sended_msg_id': instance.sendedMsgId,
      'msg_id': instance.msgId,
      'mobile_no': instance.mobileNo,
      'sch_short_nm': instance.schShortNm,
      'scholar_no': instance.scholarNo,
      'sended_date': instance.sendedDate,
      'sended_by': instance.sendedBy,
      'is_seen': instance.isSeen,
      'seen_on': instance.seenOn,
      'is_starred': instance.isStarred,
      'starred_on': instance.starredOn,
      'is_reply_done': instance.isReplyDone,
      'reply_on': instance.replyOn,
      'is_fcm_sended': instance.isFcmSended,
      'admission_id': instance.admissionId,
      'class_subject_videos_id': instance.classSubjectVideosId,
      'class_id': instance.classId,
      'subject_id': instance.subjectId,
      'msg_mst': instance.msgMst?.toJson(),
      'student': instance.student?.toJson(),
    };

MsgMst _$MsgMstFromJson(Map<String, dynamic> json) => MsgMst(
      msgId: (json['msg_id'] as num?)?.toInt(),
      msgChatType: json['msg_chat_type'] as String?,
      fiveMobileNumber: (json['five_mobile_number'] as List<dynamic>?)
          ?.map((e) => FiveMobileNumber.fromJson(e as Map<String, dynamic>))
          .toList(),
      subjectText: json['subject_text'] as String?,
      showUpto: json['show_upto'] as String?,
      msgPriority: (json['msg_priority'] as num?)?.toInt(),
      msgSgroupId: (json['msg_sgroup_id'] as num?)?.toInt(),
      isReplyType: (json['is_reply_type'] as num?)?.toInt(),
      isReplyRequiredAny: (json['is_reply_required_any'] as num?)?.toInt(),
      isActive: (json['is_active'] as num?)?.toInt(),
      entryDate: json['entry_date'] as String?,
      entryBy: (json['entry_by'] as num?)?.toInt(),
      editDate: json['edit_date'] as String?,
      editBy: (json['edit_by'] as num?)?.toInt(),
      schoolId: json['school_id'] as String?,
      noOfRecipients: (json['no_of_recipients'] as num?)?.toInt(),
      seen: (json['seen'] as num?)?.toInt(),
      respond: (json['respond'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      subgroup: json['subgroup'] == null
          ? null
          : Subgroup.fromJson(json['subgroup'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MsgMstToJson(MsgMst instance) => <String, dynamic>{
      'msg_id': instance.msgId,
      'msg_chat_type': instance.msgChatType,
      'five_mobile_number':
          instance.fiveMobileNumber?.map((e) => e.toJson()).toList(),
      'subject_text': instance.subjectText,
      'show_upto': instance.showUpto,
      'msg_priority': instance.msgPriority,
      'msg_sgroup_id': instance.msgSgroupId,
      'is_reply_type': instance.isReplyType,
      'is_reply_required_any': instance.isReplyRequiredAny,
      'is_active': instance.isActive,
      'entry_date': instance.entryDate,
      'entry_by': instance.entryBy,
      'edit_date': instance.editDate,
      'edit_by': instance.editBy,
      'school_id': instance.schoolId,
      'no_of_recipients': instance.noOfRecipients,
      'seen': instance.seen,
      'respond': instance.respond,
      'createdAt': instance.createdAt,
      'subgroup': instance.subgroup?.toJson(),
    };

FiveMobileNumber _$FiveMobileNumberFromJson(Map<String, dynamic> json) =>
    FiveMobileNumber(
      studentMainId: (json['student_main_id'] as num?)?.toInt(),
      mobileNo: (json['mobile_no'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FiveMobileNumberToJson(FiveMobileNumber instance) =>
    <String, dynamic>{
      'student_main_id': instance.studentMainId,
      'mobile_no': instance.mobileNo,
    };

Subgroup _$SubgroupFromJson(Map<String, dynamic> json) => Subgroup(
      msgSgroupId: (json['msg_sgroup_id'] as num?)?.toInt(),
      msgSgroupName: json['msg_sgroup_name'] as String?,
      isActive: (json['is_active'] as num?)?.toInt(),
      addedDate: json['added_date'] as String?,
      addedUserId: (json['added_user_id'] as num?)?.toInt(),
      editedDate: json['edited_date'] as String?,
      editedUserId: (json['edited_user_id'] as num?)?.toInt(),
      msgGroupId: (json['msg_group_id'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      isDeleted: (json['is_deleted'] as num?)?.toInt(),
      group: json['group'] == null
          ? null
          : Group.fromJson(json['group'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubgroupToJson(Subgroup instance) => <String, dynamic>{
      'msg_sgroup_id': instance.msgSgroupId,
      'msg_sgroup_name': instance.msgSgroupName,
      'is_active': instance.isActive,
      'added_date': instance.addedDate,
      'added_user_id': instance.addedUserId,
      'edited_date': instance.editedDate,
      'edited_user_id': instance.editedUserId,
      'msg_group_id': instance.msgGroupId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'is_deleted': instance.isDeleted,
      'group': instance.group?.toJson(),
    };

Group _$GroupFromJson(Map<String, dynamic> json) => Group(
      msgGroupId: (json['msg_group_id'] as num?)?.toInt(),
      msgGroupName: json['msg_group_name'] as String?,
      isActive: (json['is_active'] as num?)?.toInt(),
      addedDate: json['added_date'] as String?,
      addedUserId: (json['added_user_id'] as num?)?.toInt(),
      editedDate: json['edited_date'] as String?,
      editedUserId: (json['edited_user_id'] as num?)?.toInt(),
      isDeleted: (json['is_deleted'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GroupToJson(Group instance) => <String, dynamic>{
      'msg_group_id': instance.msgGroupId,
      'msg_group_name': instance.msgGroupName,
      'is_active': instance.isActive,
      'added_date': instance.addedDate,
      'added_user_id': instance.addedUserId,
      'edited_date': instance.editedDate,
      'edited_user_id': instance.editedUserId,
      'is_deleted': instance.isDeleted,
    };

Student _$StudentFromJson(Map<String, dynamic> json) => Student(
      studentMainId: (json['student_main_id'] as num?)?.toInt(),
      studentName: json['student_name'] as String?,
      studentDob: json['student_dob'] as String?,
      studentEmail: json['student_email'] as String?,
      scholarType: json['scholar_type'] as String?,
      color: json['color'] as String?,
      studentNumber: (json['student_number'] as num?)?.toInt(),
      studentFamilyMobileNumber:
          json['student_family_mobile_number'] as String?,
      tabActiveByMobile: json['tab_active_by_mobile'] as String?,
      tabActiveStatus: (json['tab_active_status'] as num?)?.toInt(),
      schShortNm: json['sch_short_nm'] as String?,
      noticeMsg: json['noticeMsg'] as String?,
      remark: json['remark'] as String?,
      isActive: (json['is_active'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StudentToJson(Student instance) => <String, dynamic>{
      'student_main_id': instance.studentMainId,
      'student_name': instance.studentName,
      'student_dob': instance.studentDob,
      'student_email': instance.studentEmail,
      'scholar_type': instance.scholarType,
      'color': instance.color,
      'student_number': instance.studentNumber,
      'student_family_mobile_number': instance.studentFamilyMobileNumber,
      'tab_active_by_mobile': instance.tabActiveByMobile,
      'tab_active_status': instance.tabActiveStatus,
      'sch_short_nm': instance.schShortNm,
      'noticeMsg': instance.noticeMsg,
      'remark': instance.remark,
      'is_active': instance.isActive,
    };
