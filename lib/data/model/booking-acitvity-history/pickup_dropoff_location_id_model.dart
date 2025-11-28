import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pickup_dropoff_location_id_model.g.dart';

@JsonSerializable()
class PickupDropoffLocationIdModel
    implements BaseModel<PickupDropoffLocationEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;
  @JsonKey(defaultValue: '')
  final String? address;
  @JsonKey(defaultValue: '')
  final String? name;
  @JsonKey(defaultValue: '')
  final String? province;

  PickupDropoffLocationIdModel({
    this.id,
    this.address,
    this.name,
    this.province,
  });

  factory PickupDropoffLocationIdModel.fromJson(Map<String, dynamic> json) =>
      _$PickupDropoffLocationIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$PickupDropoffLocationIdModelToJson(this);

  @override
  PickupDropoffLocationEntity toEntity() {
    return PickupDropoffLocationEntity(
      id: id ?? '',
      address: address ?? '',
      name: name ?? '',
      province: province ?? '',
    );
  }
}
