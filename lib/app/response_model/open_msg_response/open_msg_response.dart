import 'package:json_annotation/json_annotation.dart';

part 'open_msg_response.g.dart';

@JsonSerializable()
class OpenMsgResponse {
  bool? status;
  OpenMsgData? data;

  OpenMsgResponse({this.status, this.data});

  factory OpenMsgResponse.fromJson(Map<String, dynamic> json) => _$OpenMsgResponseFromJson(json);
  Map<String, dynamic> toJson() => _$OpenMsgResponseToJson(this);
}

@JsonSerializable()
class OpenMsgData {
  MsgDetail? msg_detail;
  List<MsgBody>? msg_body;
  int? is_reply_done;

  OpenMsgData({this.msg_detail, this.msg_body, this.is_reply_done});
  factory OpenMsgData.fromJson(Map<String, dynamic> json) => _$OpenMsgDataFromJson(json);
  Map<String, dynamic> toJson() => _$OpenMsgDataToJson(this);
}

@JsonSerializable()
class MsgDetail {
  int? msg_id;
  String? msg_chat_type;
  String? five_mobile_number;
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
  int? no_of_recipients;
  int? seen;
  int? respond;
  String? createdAt;

  MsgDetail({this.msg_id, this.msg_chat_type, this.five_mobile_number, this.subject_text, this.show_upto, this.msg_priority, this.msg_sgroup_id, this.is_reply_type, this.is_reply_required_any, this.is_active, this.entry_date, this.entry_by, this.edit_date, this.edit_by, this.school_id, this.no_of_recipients, this.seen, this.respond, this.createdAt});

  factory MsgDetail.fromJson(Map<String, dynamic> json) => _$MsgDetailFromJson(json);
  Map<String, dynamic> toJson() => _$MsgDetailToJson(this);
}

@JsonSerializable()
class MsgBody {
  String? msg_type;
  List<TypeDataList>? data;

  MsgBody({this.msg_type, this.data});

  factory MsgBody.fromJson(Map<String, dynamic> json) => _$MsgBodyFromJson(json);
  Map<String, dynamic> toJson() => _$MsgBodyToJson(this);
}

@JsonSerializable()
class TypeDataList {
  int? msg_body_id;
  int? msg_id;
  String? msg_type;
  DataText? data_text;
  int? is_reply_required;
  int? ordersno;

  TypeDataList({this.msg_body_id, this.msg_id, this.msg_type, this.data_text, this.is_reply_required, this.ordersno});

  factory TypeDataList.fromJson(Map<String, dynamic> json) => _$TypeDataListFromJson(json);
  Map<String, dynamic> toJson() => _$TypeDataListToJson(this);
}

@JsonSerializable()
class DataText {
  String? title;
  String? text;
  String? link;
  List<OptionsData>? options;
  String? placeholder;

  DataText({this.title, this.text, this.link, this.options, this.placeholder});

  factory DataText.fromJson(Map<String, dynamic> json) => _$DataTextFromJson(json);
  Map<String, dynamic> toJson() => _$DataTextToJson(this);
}

@JsonSerializable()
class OptionsData {
  String? option;
  bool? isSelect;

  OptionsData({this.option, this.isSelect = false});

  factory OptionsData.fromJson(Map<String, dynamic> json) => _$OptionsDataFromJson(json);
  Map<String, dynamic> toJson() => _$OptionsDataToJson(this);
}

/*class MsgBody {
  int? msg_body_id;
  int? msg_id;
  String? msg_type;
  DataText? data_text;
  int? is_reply_required;
  int? ordersno;

  MsgBody({this.msg_body_id, this.msg_id, this.msg_type, this.data_text, this.is_reply_required, this.ordersno});
  }

class DataText {
  String? text;
  String? title;
  String? link;
  List<TypeOptions>? options;
  String? placeholder;
  String? mime;

  DataText({this.text, this.title, this.link, this.options, this.placeholder, this.mime});

  factory DataText.fromJson(Map<String, dynamic> json) => _$DataTextFromJson(json);
  Map<String, dynamic> toJson() => _$DataTextToJson(this);
  }

class TypeOptions {
  String? option;
  bool? isSelect;

  TypeOptions({this.option, this.isSelect = false});

  factory TypeOptions.fromJson(Map<String, dynamic> json) => _$TypeOptionsFromJson(json);
  Map<String, dynamic> toJson() => _$TypeOptionsToJson(this);
}*/
