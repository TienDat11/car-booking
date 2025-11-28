import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';

part 'wallet_user_model.g.dart';

@JsonSerializable()
class WalletUserModel implements BaseModel<WalletUserEntity> {
  @JsonKey(defaultValue: '')
  final String? userId;
  @JsonKey(defaultValue: '')
  final String? fullName;
  @JsonKey(defaultValue: '')
  final String? phone;
  @JsonKey(defaultValue: '')
  final String? licensePlate;
  @JsonKey(defaultValue: '')
  final String? vehicleBrand;

  const WalletUserModel({this.userId, this.fullName, this.phone, this.licensePlate, this.vehicleBrand});

  factory WalletUserModel.fromJson(Map<String, dynamic> json) =>
      _$WalletUserModelFromJson(json);
  Map<String, dynamic> toJson() => _$WalletUserModelToJson(this);

  @override
  WalletUserEntity toEntity() => WalletUserEntity(
        userId: userId ?? '',
        fullName: fullName ?? '',
        phone: phone ?? '',
        licensePlate: licensePlate ?? '',
        vehicleBrand: vehicleBrand ?? '',
      );
}
