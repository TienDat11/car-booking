
part of 'account_profile_bloc.dart';

@freezed
class AccountProfileEvent extends BaseEvent with _$AccountProfileEvent {
  const factory AccountProfileEvent.initial() = InitialEvent;
  const factory AccountProfileEvent.autoRenewal({required String userId, required bool isAutoRenew,}) = _AutoRenewalEvent;
} 