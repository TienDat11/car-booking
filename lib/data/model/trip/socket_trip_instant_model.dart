import 'package:carbooking/data/model/location/location_model.dart';
import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/enums/accept_trip_popup_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:json_annotation/json_annotation.dart';

part 'socket_trip_instant_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SocketTripInstantModel implements BaseModel<SocketTripInstantEntity> {
  @JsonKey(name: 'tripId', defaultValue: '')
  final String tripId;

  @JsonKey(name: 'pickupLocation')
  final LocationModel pickupLocation;

  @JsonKey(name: 'phoneCustomer', defaultValue: '')
  final String phoneCustomer;

  @JsonKey(name: 'vehicleType', defaultValue: '')
  final String vehicleType;

  @JsonKey(name: 'point', defaultValue: 0)
  final int point;

  @JsonKey(name: 'type', defaultValue: '')
  final String type;

  const SocketTripInstantModel({
    required this.tripId,
    required this.pickupLocation,
    required this.phoneCustomer,
    required this.vehicleType,
    required this.point,
    required this.type,
  });

  factory SocketTripInstantModel.fromJson(Map<String, dynamic> json) =>
      _$SocketTripInstantModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocketTripInstantModelToJson(this);

  @override
  SocketTripInstantEntity toEntity() {
    return SocketTripInstantEntity(
      tripId: tripId,
      pickupName: pickupLocation.name ?? pickupLocation.displayName ?? '',
      pickupLocation: _pickupAddressFrom(pickupLocation),
      phoneCustomer: phoneCustomer,
      vehicleType: VehicleType.fromValue(vehicleType),
      point: point,
      type: AcceptTripPopupType.fromValue(type),
    );
  }
}

String _pickupAddressFrom(LocationModel loc) {
  String joinNonEmpty(List<String?> parts, String sep) => parts
      .where((s) => (s?.trim().isNotEmpty ?? false))
      .map((s) => s!.trim())
      .join(sep);

  final streetLine = joinNonEmpty([loc.houseNumber, loc.street], ' ');

  final built =
      joinNonEmpty([streetLine, loc.ward, loc.district, loc.province], ', ');

  final dn = loc.displayName?.trim();
  if (dn != null && dn.isNotEmpty) return dn;
  if (built.isNotEmpty) return built;
  return loc.name?.trim() ?? '';
}
