part of 'login_bloc.dart';

@freezed
class LoginEvent extends BaseEvent with _$LoginEvent {
  const factory LoginEvent.initial() = _InitialEvent;
  const factory LoginEvent.loginRequest(LoginBody loginRequest) =
      _LoginRequestEvent;
  const factory LoginEvent.contactZalo() = _ContactZaloEvent;
}
