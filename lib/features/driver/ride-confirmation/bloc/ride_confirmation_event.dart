part of 'ride_confirmation_bloc.dart';

@freezed
class RideConfirmationEvent extends BaseEvent with _$RideConfirmationEvent {
  const factory RideConfirmationEvent.initial() = InitialEvent;

  /// Sự kiện huỷ cuốc
  const factory RideConfirmationEvent.cancelTripPressed() = CancelTripPressed;

  /// Sự kiện liên hệ với khách hàng (gọi điện)
  const factory RideConfirmationEvent.contactCustomerPressed() =
      ContactCustomerPressed;

  /// Sự kiện nhắn tin cho người đặt cuốc
  const factory RideConfirmationEvent.sendMessageToBookerPressed() =
      SendMessageToBookerPressed;
}
