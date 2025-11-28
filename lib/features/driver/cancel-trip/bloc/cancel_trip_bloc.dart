// Dart imports:
import 'dart:async';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/driver/accept-trip/accept_trip_screen.dart';
import 'package:carbooking/features/driver/cancel-trip/cancel_trip_screen.dart';

part 'cancel_trip_event.dart';
part 'cancel_trip_state.dart';
part 'cancel_trip_bloc.freezed.dart';

class CancelTripBloc extends BaseBloc<CancelTripEvent, CancelTripState> {
  final AppRouter router;
  CancelTripBloc({required this.router}) : super(CancelTripState()) {
    on<InitialEvent>(onInit);
    on<SelectCancelReason>(onSelectCancelReason);
    on<ConfirmCancelTripEvent>(onConfirmCancelTrip);
  }

  Future<void> onInit(
      InitialEvent event, Emitter<CancelTripState> emit) async {}
  void onSelectCancelReason(
      SelectCancelReason event, Emitter<CancelTripState> emit) {
    emit(state.copyWith(cancelReason: event.reason));
  }

  Future<void> onConfirmCancelTrip(
      ConfirmCancelTripEvent event, Emitter<CancelTripState> emit) async {
    // router.pop<DriverTripStatusType>(DriverTripStatusType.canceled);
  }
}
