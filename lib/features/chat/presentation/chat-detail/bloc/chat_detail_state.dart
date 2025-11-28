part of 'chat_detail_bloc.dart';

@freezed
class ChatDetailState with _$ChatDetailState implements BaseState {
  @Implements<BaseState>()
  const factory ChatDetailState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default([]) List<LatestMessageEntity> receivedMessages,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasMore,
    @Default(false) bool shouldScrollToBottom,
    @Default('') String currentUserId,
    TripIdHistoryEntity? roomAddress,
    String? currentRoomId,
    MessageRequestBody? sendMessage,
    FileMessageRequest? sendFiltMessage,
  }) = _ChatDetailState;
}
