import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_driver_partner_model.g.dart';

@JsonSerializable()
class UserDriverParnerModel {
  @JsonKey(name: '_id')
  final String? userId;
  final String? fullName;
  final String? phone;
  final String? licensePlate;
  final String? vehicleBrand;

  UserDriverParnerModel(
    this.licensePlate,
    this.vehicleBrand, {
    this.userId,
    this.fullName,
    this.phone,
  });

  factory UserDriverParnerModel.fromJson(Map<String, dynamic> json) =>
      _$UserDriverParnerModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDriverParnerModelToJson(this);

  WalletUserEntity toEntity() {
    return WalletUserEntity(
      userId: userId ?? '',
      fullName: fullName ?? '',
      phone: phone ?? '',
      licensePlate: licensePlate ?? '',
      vehicleBrand: vehicleBrand ?? '',
    );
  }
}