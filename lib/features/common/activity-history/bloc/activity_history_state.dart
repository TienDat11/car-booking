part of 'activity_history_bloc.dart';

@freezed
class ActivityHistoryState with _$ActivityHistoryState implements BaseState {
  @Implements<BaseState>()
  const factory ActivityHistoryState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    
    @Default(false) bool isLoadingScheduled,
    @Default(false) bool hasMoreScheduled,
    @Default([]) List<BookingActivityHistoryEntity> scheduleRides,
    // lịch sử hoạt động
    @Default(false) bool isLoadingHistory,
    @Default(false) bool hasMoreHistory,
    @Default([]) List<BookingActivityHistoryEntity> bookingHistory,
    @Default('') String displayStatus,
    UserEntity? user,
  }) = _ActivityHistoryState;
}
