part of 'ride_point_add_comfirm_bloc.dart';

@freezed
class RidePointAddComfirmEvent extends BaseEvent with _$RidePointAddComfirmEvent {
  const factory RidePointAddComfirmEvent.initial() = _InitialEvent;
  const factory RidePointAddComfirmEvent.confirm(DepositBody body) = _ConfirmEvent;
  
}