part of 'ride_point_add_bloc.dart';

@freezed
class RidePointAddState with _$RidePointAddState implements BaseState {
  @Implements<BaseState>()
  const factory RidePointAddState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(0) int convertedAmount,
  }) = _RidePointAddState;
}
