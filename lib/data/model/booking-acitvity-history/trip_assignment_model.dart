import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';

part 'trip_assignment_model.g.dart';

@JsonSerializable()
class TripAssignmentModel implements BaseModel<TripAssignmentEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;
  @JsonKey(defaultValue: '')
  final String? driverId;
  @JsonKey(defaultValue: '')
  final String? phone;
  @JsonKey(defaultValue: '')
  final String? fullName;
  @JsonKey(defaultValue: '')
  final String? tripId;
  @JsonKey(defaultValue: '')
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  @JsonKey(defaultValue: '')
  final String? reason;
  @JsonKey(defaultValue: '')
  final String? typeTrip;

  const TripAssignmentModel({
    this.id,
    this.driverId,
    this.phone,
    this.fullName,
    this.tripId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.reason,
    this.typeTrip,
  });

  factory TripAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$TripAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripAssignmentModelToJson(this);

  @override
  TripAssignmentEntity toEntity() {
    return TripAssignmentEntity(
      id: id ?? '',
      driverId: driverId ?? '',
      phone: phone ?? '',
      fullName: fullName ?? '',
      tripId: tripId ?? '',
      status: status ?? '',
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      reason: reason ?? '',
      typeTrip: typeTrip ?? '',
    );
  }
}
