import 'package:carbooking/data/model/base/mixins.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/data/model/location/location_model.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/domain/enums/enum.dart';
import '../../../features/auth/data/model/response/subscription_info_model.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel with Identifiable implements BaseModel<UserEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  @override
  final String? id;

  @JsonKey(name: 'phone', defaultValue: '')
  final String? phone;

  @JsonKey(name: 'password', defaultValue: '')
  final String? password;

  @JsonKey(name: 'fullName', defaultValue: '')
  final String? fullName;

  @JsonKey(name: 'userType', defaultValue: '')
  final String? userType;

  @JsonKey(name: 'status', defaultValue: '')
  final String? status;

  @JsonKey(name: 'lockedAt')
  final DateTime? lockedAt;

  @JsonKey(name: 'lockedReason', defaultValue: '')
  final String? lockedReason;

  @JsonKey(name: 'otp', defaultValue: '')
  final String? otp;

  @JsonKey(name: 'role', defaultValue: '')
  final String? role;

  @JsonKey(name: 'roleId', defaultValue: '')
  final String? roleId;

  @JsonKey(name: 'permissionId', defaultValue: '')
  final String? permissionId;

  @JsonKey(name: 'lastLogin')
  final DateTime? lastLogin;

  @JsonKey(name: 'isOnline', defaultValue: false)
  final bool? isOnline;

  @JsonKey(name: 'deviceId', defaultValue: '')
  final String? deviceId;

  @JsonKey(name: 'isDriver', defaultValue: false)
  final bool? isDriver;

  @JsonKey(name: 'location')
  final LocationModel? location;

  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  @JsonKey(name: 'licensePlate', defaultValue: '')
  final String? licensePlate;

  @JsonKey(name: 'vehicleType', defaultValue: '')
  final String? vehicleType;

  @JsonKey(name: 'vehicleBrand', defaultValue: '')
  final String? vehicleBrand;

  @JsonKey(name: 'vehicleColor', defaultValue: '')
  final String? vehicleColor;

  @JsonKey(name: 'subscriptionEndDate')
  final DateTime? subscriptionEndDate;

  @JsonKey(name: 'subscriptionType')
  final SubscriptionType? subscriptionType;

  @JsonKey(name: 'autoRenewal', defaultValue: false)
  final bool? autoRenewal;

  const UserModel(
      {this.id,
      this.phone,
      this.password,
      this.fullName,
      this.userType,
      this.status,
      this.lockedAt,
      this.lockedReason,
      this.otp,
      this.role,
      this.roleId,
      this.permissionId,
      this.lastLogin,
      this.isOnline,
      this.deviceId,
      this.isDriver,
      this.location,
      this.createdAt,
      this.updatedAt,
      this.licensePlate,
      this.vehicleType,
      this.vehicleBrand,
      this.vehicleColor,
      this.autoRenewal,
      this.subscriptionEndDate,
      this.subscriptionType});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  VehicleType get enumVehicle => VehicleType.fromValue(vehicleType);
  AccountStatus get enumAccountStatus => AccountStatus.fromValue(status);

  @override
  UserEntity toEntity() => UserEntity(
        id: id ?? '',
        phone: phone ?? '',
        fullName: fullName ?? '',
        userType: userType ?? '',
        status: enumAccountStatus,
        isDriver: (isDriver ?? false),
        isOnline: (isOnline ?? false),
        role: UserType.fromValue(role ?? ''),
        licensePlate: licensePlate ?? '',
        vehicleType: VehicleType.fromValue(vehicleType),
        vehicleBrand: vehicleBrand ?? '',
        vehicleColor: vehicleColor ?? '',
        autoRenewal: autoRenewal ?? false,
        subscriptionEndDate: subscriptionEndDate,
        subscriptionType: subscriptionType,
        password: password ?? '',
        otp: otp ?? '',
        createdAt: createdAt ?? DateTime.now(),
        updatedAt: updatedAt ?? DateTime.now(),
        lastLogin: lastLogin ?? DateTime.now(),
        lockedAt: lockedAt ?? DateTime.now(),
        lockedReason: lockedReason ?? '',
      );
}
