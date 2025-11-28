import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/point_utils.dart';
import 'package:carbooking/data/request/wallet-point/with_draw_body.dart';
import 'package:carbooking/domain/usecases/wallet/with_draw_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_withdraw_event.dart';
part 'ride_point_withdraw_state.dart';
part 'ride_point_withdraw_bloc.freezed.dart';

class RidePointWithdrawBloc
    extends BaseBloc<RidePointWithdrawEvent, RidePointWithdrawState> {
  final WithDrawUsecase withDrawUsecase;
  final AppRouter router;
  RidePointWithdrawBloc({required this.withDrawUsecase, required this.router})
      : super(RidePointWithdrawState()) {
    on<InitialEvent>(_onInitial);
    on<WithdrawPointsEvent>(withdrawPoints);
    on<ConvertedAmountEvent>(convertedAmount);
  }
  Future<void> _onInitial(
      InitialEvent event, Emitter<RidePointWithdrawState> emit) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      // Simulate initial loading
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(isInitialLoading: false));
    } on AppException catch (e) {
      emit(state.copyWith(
          isInitialLoading: false, isLoading: false, errorMessage: e.message));
    }
  }

  Future<void> withdrawPoints(
      WithdrawPointsEvent event, Emitter<RidePointWithdrawState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final transaction = await withDrawUsecase(event.body);
      emit(state.copyWith(isLoading: false));
      print("hihihi ${transaction}");
      router.push(
        RidePointWithdrawSuccessRoute(transactionDetailEntity: transaction),
      );
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }

  Future<void> convertedAmount(
      ConvertedAmountEvent event, Emitter<RidePointWithdrawState> emit) async {
    emit(state.copyWith(
        convertedAmount: PointUtils.pointsToAmount(event.point),
        errorMessage: null));
  }
}
