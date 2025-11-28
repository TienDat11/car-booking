part of 'activity_history_bloc.dart';

@freezed
class ActivityHistoryEvent extends BaseEvent with _$ActivityHistoryEvent {
  const factory ActivityHistoryEvent.initial() = Initial;
  const factory ActivityHistoryEvent.loadMoreHistory() = LoadMoreHistoryEvent;
  const factory ActivityHistoryEvent.loadMoreScheduled() = LoadMoreScheduledEvent;
}
