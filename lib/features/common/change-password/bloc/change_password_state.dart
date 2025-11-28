part of 'change_password_bloc.dart';

@freezed
class ChangePasswordState with _$ChangePasswordState implements BaseState {
  const factory ChangePasswordState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _ChangePasswordState;
}
