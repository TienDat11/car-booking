part of 'chat_list_bloc.dart';

@freezed
class ChatListState with _$ChatListState implements BaseState {
  @Implements<BaseState>()
  const factory ChatListState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    // chat
    @Default(false) bool isLoadingHasMore,
    @Default(false) bool hasMore,
    @Default([]) List<RoomsChatHistoryEntity> chatRooms,
    LatestMessageEntity? receivedMessage,
    String? errorMessage,
  }) = _ChatListState;
}
