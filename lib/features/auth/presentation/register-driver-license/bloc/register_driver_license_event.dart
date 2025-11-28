part of 'register_driver_license_bloc.dart';

@freezed
class RegisterDriverLicenseEvent extends BaseEvent with _$RegisterDriverLicenseEvent {
  const factory RegisterDriverLicenseEvent.initial() = _InitialEvent;
}