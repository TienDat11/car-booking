part of 'ride_cancelation_bloc.dart';

@freezed
class RideCancelationState with _$RideCancelationState implements BaseState {
  @Implements<BaseState>()
  const factory RideCancelationState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    @Default(CancelReasonType.CUSTOMER_CANCEL) CancelReasonType cancelReason,
    TripDetailEntity? tripDetail,
  }) = _RideCancelationState;
}
