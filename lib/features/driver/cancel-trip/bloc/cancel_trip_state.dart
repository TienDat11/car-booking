part of 'cancel_trip_bloc.dart';

@freezed
class CancelTripState with _$CancelTripState implements BaseState {
  @Implements<BaseState>()
  const factory CancelTripState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    @Default(DriverCancelReason.customerCancelled)
    DriverCancelReason cancelReason,
  }) = _CancelTripState;
}
