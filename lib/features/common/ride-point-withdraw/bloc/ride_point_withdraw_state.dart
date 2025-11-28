part of 'ride_point_withdraw_bloc.dart';

@freezed
class RidePointWithdrawState
    with _$RidePointWithdrawState
    implements BaseState {
  @Implements<BaseState>()
  const factory RidePointWithdrawState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(0) int convertedAmount,
  }) = _RidePointWithdrawState;
}
