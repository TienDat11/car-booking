import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_data_entity.freezed.dart';

@freezed
class UserDataEntity with _$UserDataEntity {
  const factory UserDataEntity({
    String? userId,
    String? fullName,
    String? phone,
    String? licensePlate,
    String? vehicleBrand,
    String? vehicleType,
  }) = _UserDataEntity;

  /// ✅ Factory tạo entity rỗng khi dữ liệu từ API là null
  factory UserDataEntity.empty() => const UserDataEntity(
        userId: '',
        fullName: '',
        phone: '',
        licensePlate: '',
        vehicleBrand: '',
        vehicleType: '',
      );
}
