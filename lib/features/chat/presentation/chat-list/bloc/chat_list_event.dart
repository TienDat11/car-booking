part of 'chat_list_bloc.dart';

@freezed
class ChatListEvent extends BaseEvent with _$ChatListEvent {
  const factory ChatListEvent.initial() = _InitialEvent;
  const factory ChatListEvent.messageReceived(LatestMessageEntity message) = _MessageReceivedEvent;
  const factory ChatListEvent.refresh() = _RefreshEvent;
}
