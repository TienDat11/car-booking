part of 'auto_renewal_off_bloc.dart';

@freezed
class AutoRenewalOffEvent  extends BaseEvent with _$AutoRenewalOffEvent{
  const factory AutoRenewalOffEvent.initial() = _Initial;
}