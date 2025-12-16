part of 'accept_trip_bloc.dart';

@freezed
class AcceptTripEvent extends BaseEvent with _$AcceptTripEvent {
  const factory AcceptTripEvent.initial() = _InitialEvent;
  const factory AcceptTripEvent.enableReceiveTrip() = _EnableReceiveTripEvent;

  /// Socket báo có cuốc instant -> show popup
  const factory AcceptTripEvent.showTripInstantPopup(
    SocketTripInstantEntity? tripInstantPopupData,
  ) = _ShowTripPopupEvent;

  //Relaod ví điểm
  const factory AcceptTripEvent.reloadWalletEvent() = _ReloadWalletEvent;

  // Skip trip Instant
  const factory AcceptTripEvent.skipTripInstant(String tripId) =
      _SkipTripInstantEvent;
  // Skip trip Instant
  const factory AcceptTripEvent.skipTripDeposit(String tripId) =
      _SkipTripDepositEvent;
  // lắng nghe socket current trip
  const factory AcceptTripEvent.onListenSocketCurrentTrip(
          SocketCurrentTripEntity? socketCurrentTripEntity) =
      _OnListenSocketCurrentTrip;

  // cập nhật trip status lên server
  const factory AcceptTripEvent.updateTripStatus(
      TripStatus tripStatus, String? tripId) = _UpdateTripStatusEvent;

  // chuyển tới màn hình hủy chuyến
  const factory AcceptTripEvent.cancelTrip() = _CancelTripEvent;

  // reset lai toàn bộ state
  const factory AcceptTripEvent.resetState() = _ResetStateEvent;

  // create chat room
  const factory AcceptTripEvent.createRoom({required List<String> userIds, required String tripId}) =
      _CreateRoomEvent;

  // receive new Room
  const factory AcceptTripEvent.receiveNewRoom(RoomsChatHistoryEntity newRoom) =
      _ReceiveNewRoomEvent;
  //listen list trip deposit
  const factory AcceptTripEvent.listenTripDeposits(
      List<SocketDepositTripModel> data) = _ListenTripDepositsEvent;
  // lắng nghe trip depost reminder
  const factory AcceptTripEvent.listenTripDepositsReminderPopup(
          SocketDepositTripModel? socketDepositTripModel) =
      _ListenTripDepositsReminderPopup;
  const factory AcceptTripEvent.onTripPopupClosedReceived(
      TripPopupClosedEntity popupClosedData) = _OnTripPopupClosedReceivedEvent;
  const factory AcceptTripEvent.resetForceCloseFlag() = _ResetForceCloseFlagEvent;
}
