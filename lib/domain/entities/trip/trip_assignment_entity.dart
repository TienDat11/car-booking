import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_assignment_entity.freezed.dart';

@freezed
class TripAssignmentEntity with _$TripAssignmentEntity {
  const factory TripAssignmentEntity({
    required String id,
    required String driverId,
    required String phone,
    required String fullName,
    required String tripId,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String reason,
    required String typeTrip,
  }) = _TripAssignmentEntity;
}
