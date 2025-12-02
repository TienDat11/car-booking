import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/domain/enums/trip_status.dart';

part 'trip_popup_closed_entity.freezed.dart';
part 'trip_popup_closed_entity.g.dart';

@freezed
class TripPopupClosedEntity with _$TripPopupClosedEntity {
  const TripPopupClosedEntity._();

  const factory TripPopupClosedEntity({
    required String tripId,
    required TripStatus tripStatus,
    @JsonKey(name: 'status') required String popupStatus,
  }) = _TripPopupClosedEntity;

  factory TripPopupClosedEntity.fromJson(Map<String, dynamic> json) =>
      _$TripPopupClosedEntityFromJson(json);

  bool get isTripTakenByAnother => popupStatus == 'taken';
  bool get isValid => tripId.isNotEmpty && tripStatus.value.isNotEmpty;
}