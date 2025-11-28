part of 'driver_finding_bloc.dart';

@freezed
class DriverFindingState with _$DriverFindingState implements BaseState {
  @Implements<BaseState>()
  const factory DriverFindingState(
          {@Default(false) bool isLoading,
          @Default(false) bool isInitialLoading,
          @Default('') String errorMessage,
          TripDetailEntity? tripDetail,
          SocketCurrentTripEntity? currentTrip,
          RoomsChatHistoryEntity? newRoom,
          @Default(TripStatus.looking) TripStatus tripStatus}) =
      _DriverFindingState;
}
