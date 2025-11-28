import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'register_body.g.dart';

@CopyWith()
@JsonSerializable()
class RegisterBody {
  final String phone;
  final String password;
  final String fullName;
  final String userType;
  final String? role;
  final String? otp;
  final String? licensePlate;
  final String? vehicleType;
  final String? vehicleBrand;
  final String? vehicleColor;
  final bool? isOnline;
  final bool? autoRenewal;

  RegisterBody({
    required this.phone,
    required this.password,
    required this.fullName,
    required this.userType,
    this.role,
    this.otp,
    this.licensePlate,
    this.vehicleType,
    this.vehicleBrand,
    this.vehicleColor,
    this.isOnline,
    this.autoRenewal,
  });

  factory RegisterBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterBodyToJson(this);
}
