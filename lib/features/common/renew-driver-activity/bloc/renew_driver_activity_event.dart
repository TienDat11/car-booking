part of 'renew_driver_activity_bloc.dart';

@freezed
class RenewDriverActivityEvent extends BaseEvent
    with _$RenewDriverActivityEvent {
  const factory RenewDriverActivityEvent.initial() = InitialEvent;
  const factory RenewDriverActivityEvent.selectPackage(int index) =
      SelectPackageEvent;
  const factory RenewDriverActivityEvent.toggleAutoRenew() =
      ToggleAutoRenewEvent;
  const factory RenewDriverActivityEvent.onRenewActivity(
      RenewActivityBody body) = OnRenewActivityEvent;
}
