import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_partner_model.g.dart';

@JsonSerializable()
class UserDataModel implements BaseModel<UserDataEntity> {
  final String userId;
  final String fullName;
  final String phone;
  @JsonKey(defaultValue: '')
  final String? licensePlate;
  @JsonKey(defaultValue: '')
  final String? vehicleBrand;
  final String? vehicleType;

  UserDataModel({
    required this.userId,
    required this.fullName,
    required this.phone,
    this.licensePlate,
    this.vehicleBrand,
    this.vehicleType,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataModelToJson(this);

  @override
  UserDataEntity toEntity() {
    return UserDataEntity(
        userId: userId,
        fullName: fullName,
        phone: phone,
        licensePlate: licensePlate ?? '',
        vehicleBrand: vehicleBrand ?? '',
        vehicleType: vehicleType ?? '');
  }
}
