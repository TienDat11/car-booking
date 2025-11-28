part of 'account_profile_edit_bloc.dart';

@freezed
class AccountProfileEditEvent extends BaseEvent with _$AccountProfileEditEvent {
  const factory AccountProfileEditEvent.initial() = _InitialEvent;
  const factory AccountProfileEditEvent.submit(UpdateAccountProfileBody body) =
      _SubmitEvent;
  const factory AccountProfileEditEvent.vehicleTypeChanged(
      VehicleType vehicleType) = _VehicleTypeChangedEvent;
  const factory AccountProfileEditEvent.vehicleBrandChanged(
      String vehicleBrand) = _VehicleBrandChangedEvent;
  const factory AccountProfileEditEvent.vehicleColorChanged(
      String vehicleColor) = _VehicleColorChangedEvent;
}
