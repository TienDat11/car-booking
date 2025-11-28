part of 'welcome_bloc.dart';

@freezed
class WelcomeState with _$WelcomeState implements BaseState {
  const factory WelcomeState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
  }) = _WelcomeState;
}
