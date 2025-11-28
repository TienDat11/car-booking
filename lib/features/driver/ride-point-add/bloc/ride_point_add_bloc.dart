import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/utils/point_utils.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_add_event.dart';
part 'ride_point_add_state.dart';
part 'ride_point_add_bloc.freezed.dart';

class RidePointAddBloc extends BaseBloc<RidePointAddEvent, RidePointAddState> {
  RidePointAddBloc() : super(RidePointAddState()) {
    on<_ConvertedAmountEvent>(convertedAmount);
    on<_InitialEvent>(_onInit);
  }

  FutureOr<void> _onInit(
      _InitialEvent event, Emitter<RidePointAddState> emit) {}

  Future<void> convertedAmount(
      _ConvertedAmountEvent event, Emitter<RidePointAddState> emit) async {
    emit(state.copyWith(
        convertedAmount: PointUtils.pointsToAmount(event.point),
        errorMessage: null));
  }
}
