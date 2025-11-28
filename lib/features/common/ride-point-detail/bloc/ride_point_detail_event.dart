part of 'ride_point_detail_bloc.dart';

@freezed
class RidePointDetailEvent extends BaseEvent with _$RidePointDetailEvent {
  const factory RidePointDetailEvent.initial(String transactionId) = _Initial;
}
