import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'change_password_body.g.dart';

@CopyWith()
@JsonSerializable()
class ChangePasswordBody {
  final String oldPassword;
  final String newPassword;
  final String confirmPassword;

  ChangePasswordBody({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
  });

  factory ChangePasswordBody.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordBodyToJson(this);
}
