part of 'notification_bloc.dart';

@freezed
class NotificationState with _$NotificationState implements BaseState {
  @Implements<BaseState>()
  const factory NotificationState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default([]) List<NotificationEntity> notifications,
  }) = _NotificationState;
}
