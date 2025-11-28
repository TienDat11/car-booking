part of 'role_selection_bloc.dart';

@freezed
class RoleSelectionEvent extends BaseEvent with _$RoleSelectionEvent {
  const factory RoleSelectionEvent.initial() = InitialEvent;

  const factory RoleSelectionEvent.selectRole(UserType userType) =
      SelectRoleEvent;
  const factory RoleSelectionEvent.onpressContinue() = OnpressContinueEvent;
}
