import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/domain/usecases/payment-info/payment_info_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/deposit_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_add_comfirm_event.dart';
part 'ride_point_add_comfirm_state.dart';
part 'ride_point_add_comfirm_bloc.freezed.dart';

class RidePointAddComfirmBloc
    extends BaseBloc<RidePointAddComfirmEvent, RidePointAddComfirmState> {
  final PaymentInfoUsecase paymentInfoUsecase;
  final DepositUsecase depositUsecase;
  final AppRouter router;
  RidePointAddComfirmBloc(
      {required this.depositUsecase,
      required this.router,
      required this.paymentInfoUsecase})
      : super(RidePointAddComfirmState()) {
    on<_InitialEvent>(_onInitial);
    on<_ConfirmEvent>(_onConfirm);
  }

  FutureOr<void> _onInitial(
    _InitialEvent event,
    Emitter<RidePointAddComfirmState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      final result = await paymentInfoUsecase();
      print(result);
      emit(state.copyWith(
        isInitialLoading: false,
        paymentInfo: result,
      ));
    } on AppException catch (e) {
      print('AppException: $e');
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  FutureOr<void> _onConfirm(
      _ConfirmEvent event, Emitter<RidePointAddComfirmState> emit) async {
    emit(state.copyWith(errorMessage: '', isLoading: true));
    try {
      final result = await depositUsecase(event.body);
      emit(state.copyWith(isLoading: false));
      print(result.toString());
      print(state.paymentInfo);

      router.push(RidePointAddSuccessRoute(
        transactionEntity: result,
        paymentInfo: state.paymentInfo,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, isLoading: true));
    }
  }
}
