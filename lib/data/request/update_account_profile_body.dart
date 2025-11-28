import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_account_profile_body.g.dart';

@CopyWith()
@JsonSerializable(includeIfNull: false)
class UpdateAccountProfileBody {
  final String fullName;
  final String? licensePlate;
  final String? vehicleType;
  final String? vehicleBrand;
  final String? vehicleColor;

  UpdateAccountProfileBody({
    required this.fullName,
    required this.licensePlate,
    required this.vehicleType,
    required this.vehicleBrand,
    required this.vehicleColor,
  });

  factory UpdateAccountProfileBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateAccountProfileBodyFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateAccountProfileBodyToJson(this);
}
