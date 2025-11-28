import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_entity.freezed.dart';

@freezed
class AddressEntity with _$AddressEntity {
  const factory AddressEntity({
    required String fullAddress,
    double? lat,
    double? lon,
  }) = _AddressEntity;
}
