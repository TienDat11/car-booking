import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_user_entity.freezed.dart';

@freezed
class WalletUserEntity with _$WalletUserEntity {
  const factory WalletUserEntity({
    required String userId,
    required String fullName,
    required String phone,
    required String licensePlate,
    required String vehicleBrand,
  }) = _WalletUserEntity;
  
  factory WalletUserEntity.empty() => WalletUserEntity(
        userId: '',
        fullName: '',
        phone: '',
        licensePlate: '',
        vehicleBrand: '',
      );
}
