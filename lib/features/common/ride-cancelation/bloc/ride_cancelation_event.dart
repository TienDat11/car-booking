part of 'ride_cancelation_bloc.dart';

@freezed
class RideCancelationEvent extends BaseEvent with _$RideCancelationEvent {
  const factory RideCancelationEvent.initial(
      String tripId) = _InitialEvent;
  const factory RideCancelationEvent.selectCancelReason(
      CancelReasonType reason) = _SelectCancelReason;
  const factory RideCancelationEvent.cancelTripConfirm() = _CancelTripConfirm;
}
