import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/enums/trip_status.dart';

import 'package:carbooking/domain/usecases/socket/observe_socket_errors.dart';

import 'package:carbooking/domain/usecases/trip_instant/get_trip_instants_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:carbooking/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_on_going_event.dart';
part 'ride_on_going_state.dart';
part 'ride_on_going_bloc.freezed.dart';

class RideOnGoingBloc extends BaseBloc<RideOnGoingEvent, RideOnGoingState> {
  final AppRouter appRouter;

  final UpdateTripStatusUsecase updateTripInstantStatus;
  final ObserveCurrentTripInstant observeCurrentTripInstant;
  final ObserveSocketErrors observeSocketErrors;

  StreamSubscription? _currentTripSub;
  StreamSubscription? _socketErrSub;

  RideOnGoingBloc(
    this.updateTripInstantStatus,
    this.appRouter,
    this.observeCurrentTripInstant,
    this.observeSocketErrors,
  ) : super(RideOnGoingState()) {
    on<_InitialEvent>(_onInitial);
    on<_OnListenSocketCurrentTrip>(_onListenSocketCurrentTrip);
    on<_UpdateTripStatusEvent>(_onUpdateTripStatus);
  }

  Future<void> _onInitial(
      _InitialEvent event, Emitter<RideOnGoingState> emit) async {
    emit(state.copyWith(isInitialLoading: true));

    try {
      emit(state.copyWith(
        isInitialLoading: false,
        currentTrip: event.socketCurrentTripEntity,
      ));

      _listenCurrentTrip();
      _listeSocketError();
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onListenSocketCurrentTrip(
      _OnListenSocketCurrentTrip event, Emitter<RideOnGoingState> emit) async {
    emit(state.copyWith(currentTrip: event.socketCurrentTripEntity));
  }

  Future<void> _onUpdateTripStatus(
      _UpdateTripStatusEvent event, Emitter<RideOnGoingState> emit) async {
    if (state.currentTrip == null || state.currentTrip!.id != event.tripId) {
      return;
    }
    await updateTripInstantStatus(
        status: event.tripStatus, tripId: event.tripId!);
  }

  @override
  Future<void> close() async {
    // NEW: hủy sub trước
    await _currentTripSub?.cancel();

    await _socketErrSub?.cancel();
    return super.close();
  }
}

extension RideOnGoingBlocExtension on RideOnGoingBloc {
  void _listenCurrentTrip() {
    _currentTripSub = observeCurrentTripInstant().listen((trip) {
      if (trip != null) {
        add(RideOnGoingEvent.onListenSocketCurrentTrip(trip));
      }
    });
  }

  void _listeSocketError() {
    _socketErrSub = observeSocketErrors().listen((err) {
      debugPrint('Socket error: $err');
    });
  }
}
