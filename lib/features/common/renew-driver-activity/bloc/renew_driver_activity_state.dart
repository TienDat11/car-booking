part of 'renew_driver_activity_bloc.dart';

@freezed
class RenewDriverActivityState
    with _$RenewDriverActivityState
    implements BaseState {
  @Implements<BaseState>()
  const factory RenewDriverActivityState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    @Default(0) int selectedPackageIndex,
    WalletEntity? wallet,
    PackageSubscriptionEntity? subscriptionPrice,
    @Default(false) bool isAutoRenew,
  }) = _RenewDriverActivityState;
}
