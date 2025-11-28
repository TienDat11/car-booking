part of 'notification_bloc.dart';

@freezed
class NotificationEvent extends BaseEvent with _$NotificationEvent {
  const factory NotificationEvent.initial() = _InitialEvent;

  const factory NotificationEvent.notificationListener(
      List<NotificationEntity> notifications) = _NotificationListenerEvent;
}
