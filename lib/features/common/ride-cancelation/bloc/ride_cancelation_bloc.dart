// Dart imports
import 'dart:async';

// Package imports
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';

import 'package:carbooking/domain/usecases/socket/observe_socket_errors.dart';

part 'ride_cancelation_event.dart';
part 'ride_cancelation_state.dart';
part 'ride_cancelation_bloc.freezed.dart';

class RideCancelationBloc
    extends BaseBloc<RideCancelationEvent, RideCancelationState> {
  final AppRouter router;
  final GetTripDetailUsecase getTripDetailUsecase;

  RideCancelationBloc(this.router, this.getTripDetailUsecase)
      : super(const RideCancelationState()) {
    on<_InitialEvent>(_onInit);
    on<_SelectCancelReason>(_onSelectCancelReason);
    on<_CancelTripConfirm>(_onCancelTripConfirm);
  }

  // ────────────────────────────────────────────────────────────────────────────
  // Handlers
  // ────────────────────────────────────────────────────────────────────────────

  Future<void> _onInit(
      _InitialEvent event, Emitter<RideCancelationState> emit) async {
    emit(state.copyWith(isLoading: true));
    final tripDetail = await getTripDetailUsecase(event.tripId);
    emit(state.copyWith(isLoading: false, tripDetail: tripDetail));
  }

  Future<void> _onSelectCancelReason(
      _SelectCancelReason event, Emitter<RideCancelationState> emit) async {
    emit(state.copyWith(cancelReason: event.reason));
  }

  Future<void> _onCancelTripConfirm(
      _CancelTripConfirm event, Emitter<RideCancelationState> emit) async {
    if (state.tripDetail == null) return;
    router.pop(state.cancelReason);
  }
  // ────────────────────────────────────────────────────────────────────────────
  // Socket listeners
  // ────────────────────────────────────────────────────────────────────────────
}
