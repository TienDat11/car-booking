part of 'ride_booked_deposit_bloc.dart';

@freezed
class RideBookedDepositState with _$RideBookedDepositState implements BaseState {
  @Implements<BaseState>()
  const factory RideBookedDepositState(
      {@Default(false) bool isInitialLoading,
      @Default(false) bool isLoading,
      @Default('') String errorMessage,
      @Default(false) bool hasDriver,
      @Default(false) bool isTripCompleted,
      TripDetailEntity? tripDetailModel}) = _RideBookedDepositState;
}
