import 'package:json_annotation/json_annotation.dart';

part 'staredMsg_home_response.g.dart';

@JsonSerializable()
class StarredMsgResponse {
  bool? status;
  String? message;

  StarredMsgResponse({this.status, this.message});
  factory StarredMsgResponse.fromJson(Map<String, dynamic> json) => _$StarredMsgResponseFromJson(json);
  Map<String, dynamic> toJson() => _$StarredMsgResponseToJson(this);
}
