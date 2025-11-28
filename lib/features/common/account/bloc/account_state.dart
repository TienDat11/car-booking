part of 'account_bloc.dart';

@freezed
class AccountState with _$AccountState implements BaseState {
  @Implements<BaseState>()
  const factory AccountState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
    UserEntity? user,
    CheckRenewStatusEntity? checkRenewStatus,
    @Default(false) bool hasUnreadMessage,
    @Default([]) List<RoomsChatHistoryEntity> chatRooms,
  }) = _AccountState;
}
