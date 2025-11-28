part of 'ride_booked_deposit_bloc.dart';

@freezed
class RideBookedDepositEvent extends BaseEvent with _$RideBookedDepositEvent {
  const factory RideBookedDepositEvent.initial(String tripId) = _Initial;
  const factory RideBookedDepositEvent.cancelTrip() = _CancelTripEvent;
}
