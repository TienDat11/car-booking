part of 'chat_detail_bloc.dart';

@freezed
class ChatDetailEvent extends BaseEvent with _$ChatDetailEvent {
  const factory ChatDetailEvent.initial({required String roomId}) = _InitialEvent;
  const factory ChatDetailEvent.joinRoom(String roomId) = _JoinRoomEvent;
  const factory ChatDetailEvent.leaveRoom(String roomId) = _leaveRoomEvent;
  const factory ChatDetailEvent.messageReceived(LatestMessageEntity message) = _MessageReceivedEvent;
  const factory ChatDetailEvent.loadMore({required String roomId}) = _LoadMoreEvent;
  const factory ChatDetailEvent.resetScrollFlag() = _ResetScrollFlagEvent;
  const factory ChatDetailEvent.sendMessage({required String message, required String roomId, required String userId}) = _SendMessageEvent;
  const factory ChatDetailEvent.sendFileMessage({required String file, required String roomId, required String userId}) = _SendFileMessageEvent;
  const factory ChatDetailEvent.receivedRoomAddress(TripIdHistoryEntity? roomAddress) = _ReceivedRoomAddressEvent;
}