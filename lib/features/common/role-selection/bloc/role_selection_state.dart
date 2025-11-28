part of 'role_selection_bloc.dart';

@freezed
class RoleSelectionState with _$RoleSelectionState implements BaseState {
  @Implements<BaseState>()
  const factory RoleSelectionState(
      {@Default(false) bool isInitialLoading,
      @Default(false) bool isLoading,
      @Default('') String errorMessage,
      @Default(UserType.PARTNER) UserType userTypeSelected,
      @Default([]) List<Map<String, dynamic>> roles}) = _RoleSelectionState;
}
