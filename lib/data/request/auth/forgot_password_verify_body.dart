import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'forgot_password_verify_body.g.dart';

@CopyWith()
@JsonSerializable()
class ForgotPasswordVerifyBody {
  final String otp;

  ForgotPasswordVerifyBody({required this.otp});

  factory ForgotPasswordVerifyBody.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordVerifyBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordVerifyBodyToJson(this);
}
