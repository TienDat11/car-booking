import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'login_body.g.dart';

@CopyWith()
@JsonSerializable()
class LoginBody {
  final String platform;
  final String phone;
  final String password;
  final String? deviceId;

  LoginBody({
    this.platform = "app",  
    required this.phone,
    required this.password,
    this.deviceId,
  });

  factory LoginBody.fromJson(Map<String, dynamic> json) =>
      _$LoginBodyFromJson(json);

  Map<String, dynamic> toJson() => _$LoginBodyToJson(this);
}
