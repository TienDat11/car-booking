part of 'ride_on_going_bloc.dart';

@freezed
class RideOnGoingState with _$RideOnGoingState implements BaseState {
  @Implements<BaseState>()
  const factory RideOnGoingState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    SocketCurrentTripEntity? currentTrip,
  }) = _RideOnGoingState;
}
