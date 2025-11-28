// Package imports:
import 'package:bloc/bloc.dart';
import 'package:carbooking/domain/usecases/storage/storage_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/core/constants/app_svgs.dart';

part 'role_selection_event.dart';
part 'role_selection_state.dart';
part 'role_selection_bloc.freezed.dart';

class RoleSelectionBloc
    extends BaseBloc<RoleSelectionEvent, RoleSelectionState> {
  final SetUserTypeUseCase setUserTypeUseCase;
  RoleSelectionBloc({required this.setUserTypeUseCase})
      : super(const RoleSelectionState()) {
    on(_onInitial);
    on(_onSelectRole);
    on(_onContinue);
  }
  final List<Map<String, dynamic>> roles = [
    {
      'title': 'Đối tác đặt xe',
      'image': AppSvgs.receptionistSvg,
      'value': UserType.PARTNER,
    },
    {'title': 'Tài xế', 'image': AppSvgs.driverSvg, 'value': UserType.DRIVER},
  ];
}

extension HandleBloc on RoleSelectionBloc {
  void _onInitial(InitialEvent event, Emitter<RoleSelectionState> emit) {
    emit(state.copyWith(isInitialLoading: false, roles: roles));
  }

  void _onSelectRole(
      SelectRoleEvent event, Emitter<RoleSelectionState> emit) async {
    print(event.userType);

    emit(state.copyWith(userTypeSelected: event.userType));
  }

  void _onContinue(
      OnpressContinueEvent event, Emitter<RoleSelectionState> emit) {
    setUserTypeUseCase(state.userTypeSelected);
  }
}
