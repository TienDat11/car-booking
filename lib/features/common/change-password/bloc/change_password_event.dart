part of 'change_password_bloc.dart';

@freezed
class ChangePasswordEvent extends BaseEvent with _$ChangePasswordEvent {
  const factory ChangePasswordEvent.initial() = _InitialEvent;
  const factory ChangePasswordEvent.submit(ChangePasswordBody body) =
      _ChangePasswordSubmitEvent;
}
