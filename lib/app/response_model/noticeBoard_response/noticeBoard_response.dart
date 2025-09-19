import 'package:json_annotation/json_annotation.dart';

part 'noticeBoard_response.g.dart';

@JsonSerializable()
class NoticeBoardResponse {
  bool? status;
  String? message;
  List<NoticeBoardData>? data;

  NoticeBoardResponse({this.status, this.message, this.data});
  factory NoticeBoardResponse.fromJson(Map<String, dynamic> json) => _$NoticeBoardResponseFromJson(json);
  Map<String, dynamic> toJson() => _$NoticeBoardResponseToJson(this);
}

@JsonSerializable()
class NoticeBoardData {
  int? id;
  String? title;
  String? document_type;
  String? document_link;
  String? thumbnails;

  NoticeBoardData({this.id, this.title, this.document_type, this.document_link, this.thumbnails});

  factory NoticeBoardData.fromJson(Map<String, dynamic> json) => _$NoticeBoardDataFromJson(json);
  Map<String, dynamic> toJson() => _$NoticeBoardDataToJson(this);
}
