part of 'ride_confirmation_bloc.dart';

@freezed
class RideConfirmationState with _$RideConfirmationState implements BaseState {
  @Implements<BaseState>()
  const factory RideConfirmationState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
  }) = _RideConfirmationState;
}
