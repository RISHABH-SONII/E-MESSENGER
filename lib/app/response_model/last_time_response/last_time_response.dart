import 'package:json_annotation/json_annotation.dart';

part 'last_time_response.g.dart';

@JsonSerializable()
class LastTimeUpdateResponse {
  bool? status;
  String? message;
  Data? data;

  LastTimeUpdateResponse({this.status, this.message, this.data});
  factory LastTimeUpdateResponse.fromJson(Map<String, dynamic> json) => _$LastTimeUpdateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LastTimeUpdateResponseToJson(this);
}

@JsonSerializable()
class Data {
  int? id;
  String? last_visit_on;

  Data({this.id, this.last_visit_on});
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
