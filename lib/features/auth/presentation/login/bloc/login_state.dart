part of 'login_bloc.dart';

@freezed
class LoginState with _$LoginState implements BaseState {
  @Implements<BaseState>()
  const factory LoginState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    @Default(false) bool success,
  }) = _LoginState;
}
