part of 'auto_renewal_off_bloc.dart';

@freezed
class AutoRenewalOffState with _$AutoRenewalOffState implements BaseState {
  @Implements<BaseState>()
  const factory AutoRenewalOffState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default('') String currentUserId,
  }) = _AutoRenewalOffState;
}
