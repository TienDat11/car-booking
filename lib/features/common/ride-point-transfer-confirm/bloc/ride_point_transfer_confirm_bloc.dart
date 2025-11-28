import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/domain/usecases/wallet/transfer_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_transfer_confirm_event.dart';
part 'ride_point_transfer_confirm_state.dart';
part 'ride_point_transfer_confirm_bloc.freezed.dart';

class RidePointTransferConfirmBloc extends BaseBloc<
    RidePointTransferConfirmEvent, RidePointTransferConfirmState> {
  final TransferUsecase transferUsecase;
  final AppRouter router;
  RidePointTransferConfirmBloc(
      {required this.transferUsecase, required this.router})
      : super(RidePointTransferConfirmState()) {
    on<_InitialEvent>(_onInitial);
    on<_ConfirmTransferEvent>(onTransfer);
  }
  Future<void> _onInitial(
      _InitialEvent event, Emitter<RidePointTransferConfirmState> emit) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
  }

  // ignore: library_private_types_in_public_api
  Future<void> onTransfer(_ConfirmTransferEvent event,
      Emitter<RidePointTransferConfirmState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final transaction = await transferUsecase(event.body);
           emit(state.copyWith(isLoading: false));
  final result =   await router.replace<bool>(
          RidePointTransferSuccessRoute(transactionEntity: transaction));

      if(result == true){
        router.pop(true);
      }
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.message));
      ToastUtils.showError(e.message);
    }
  }
}
