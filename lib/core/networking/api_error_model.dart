import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  @JsonKey(readValue: _readMessage)
  final String? errorMessage;
  final Object? code;

  ApiErrorModel({this.errorMessage, this.code});

  static Object? _readMessage(Map json, String key) {
    return json['errorMessage'] ?? json['message'] ?? json['error'];
  }

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApiErrorModelToJson(this);
}