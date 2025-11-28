import 'package:freezed_annotation/freezed_annotation.dart';

part 'pickup_dropoff_location_entity.freezed.dart';

@freezed
class PickupDropoffLocationEntity with _$PickupDropoffLocationEntity {
  const factory PickupDropoffLocationEntity(
      {required String id,
      required String address,
      required String name,
      required String province}) = _PickupDropoffLocationEntity;

  factory PickupDropoffLocationEntity.empty() =>
      PickupDropoffLocationEntity(id: '', address: '', name: '', province: '');
}
