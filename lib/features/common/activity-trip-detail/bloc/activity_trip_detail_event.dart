part of 'activity_trip_detail_bloc.dart';

@freezed
class ActivityTripDetailEvent extends BaseEvent with _$ActivityTripDetailEvent {
  const factory ActivityTripDetailEvent.initial(String tripId) = _Initial;
  const factory ActivityTripDetailEvent.createRoom(
      {required List<String> userIds, required String tripId}) = _CreateRoomEvent;
  const factory ActivityTripDetailEvent.receiveNewRoom(
      RoomsChatHistoryEntity newRoom) = _ReceiveNewRoomEvent;
  const factory ActivityTripDetailEvent.cancelTrip() = _CancelTripEvent;
}
