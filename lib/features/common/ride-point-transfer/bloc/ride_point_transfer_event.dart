part of 'ride_point_transfer_bloc.dart';

@freezed
class RidePointTransferEvent extends BaseEvent with _$RidePointTransferEvent {
  const factory RidePointTransferEvent.initial() = Initial;
  const factory RidePointTransferEvent.onFindUsername(String phone) = _onFindUsernameEvent;
}