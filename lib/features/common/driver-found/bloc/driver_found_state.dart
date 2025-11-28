part of 'driver_found_bloc.dart';

@freezed
class DriverFoundState with _$DriverFoundState implements BaseState {
  @Implements<BaseState>()
  const factory DriverFoundState(
      {@Default(false) bool isLoading,
      @Default(false) bool isInitialLoading,
      @Default('') String errorMessage,
      InstantBookingEntity? tripEntity,
      SocketCurrentTripEntity? currentTripData,
      DateTime? comingTime,
      RoomsChatHistoryEntity? newRoom,
      @Default(false) bool driverIsArrived}) = _DriverFoundState;
}
