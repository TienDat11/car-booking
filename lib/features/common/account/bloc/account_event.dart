part of 'account_bloc.dart';

@freezed
class AccountEvent extends BaseEvent with _$AccountEvent {
  const factory AccountEvent.initial() = _InitialEvent;
  const factory AccountEvent.logout() = _LogoutEvent;
  const factory AccountEvent.receivedMessage(LatestMessageEntity msg) = _ReceivedMessageEvent;
}
