part of 'ride_point_withdraw_bloc.dart';

@freezed
class RidePointWithdrawEvent extends BaseEvent with _$RidePointWithdrawEvent {
  const factory RidePointWithdrawEvent.initial() = InitialEvent;
  const factory RidePointWithdrawEvent.withdrawPoints(WithDrawBody body) =
      WithdrawPointsEvent;
  const factory RidePointWithdrawEvent.convertedAmount(int point) =
      ConvertedAmountEvent;
}
