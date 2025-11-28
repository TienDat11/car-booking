part of 'account_delete_bloc.dart';

@freezed
class AccountDeleteEvent extends BaseEvent with _$AccountDeleteEvent {
  const factory AccountDeleteEvent.deleteRequested() = _DeleteRequested;
}
