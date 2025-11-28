import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'forgot_password_request_body.g.dart';

@CopyWith()
@JsonSerializable()
class ForgotPasswordRequestBody {
  final String phone;

  ForgotPasswordRequestBody({required this.phone});

  factory ForgotPasswordRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordRequestBodyToJson(this);
}
