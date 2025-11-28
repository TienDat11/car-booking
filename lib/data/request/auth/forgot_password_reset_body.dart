import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'forgot_password_reset_body.g.dart';

@CopyWith()
@JsonSerializable()
class ForgotPasswordResetBody {
  final String phone;
  final String otp;
  final String newPassword;

  ForgotPasswordResetBody({
    required this.phone,
    required this.otp,
    required this.newPassword,
  });

  factory ForgotPasswordResetBody.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordResetBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordResetBodyToJson(this);
}
