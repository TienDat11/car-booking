part of 'cancel_trip_bloc.dart';

@freezed
class CancelTripEvent extends BaseEvent with _$CancelTripEvent {
  const factory CancelTripEvent.initial() = InitialEvent;
  const factory CancelTripEvent.selectCancelReason(DriverCancelReason reason) =
      SelectCancelReason;
  const factory CancelTripEvent.onConfirmCancelTrip() = ConfirmCancelTripEvent;
}
