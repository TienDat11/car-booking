part of 'ride_point_transfer_confirm_bloc.dart';

@freezed
class RidePointTransferConfirmEvent extends BaseEvent
    with _$RidePointTransferConfirmEvent {
  const factory RidePointTransferConfirmEvent.initial() = _InitialEvent;
  const factory RidePointTransferConfirmEvent.confirmTransfer(
    TransferBody body,
  ) = _ConfirmTransferEvent;
}
