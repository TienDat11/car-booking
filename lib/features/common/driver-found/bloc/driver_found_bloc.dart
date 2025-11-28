// Dart imports:
import 'dart:async';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';

import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/usecases/chat/observe_new_room_usecase.dart';

import 'package:carbooking/domain/usecases/trip_instant/get_trip_instants_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/notification_utils.dart';

part 'driver_found_event.dart';
part 'driver_found_state.dart';
part 'driver_found_bloc.freezed.dart';

class DriverFoundBloc extends BaseBloc<DriverFoundEvent, DriverFoundState> {
  final AppRouter router;
  final ObserveCurrentTripInstant observeCurrentTripInstant;

  final UpdateTripStatusUsecase updateTripInstantStatusUsecase;
  final ObserveNewRoomUsecase observeNewRoomUsecase;

  StreamSubscription? _newRoomSub;

  DriverFoundBloc(
    this.router,
    this.observeCurrentTripInstant,
    this.updateTripInstantStatusUsecase,
    this.observeNewRoomUsecase,
  ) : super(const DriverFoundState()) {
    on<_InitialEvent>(_onInitialEvent);
    on<_ListenSocketCurrentTripEvent>(_onListenSocketCurrentTrip);
    on<_CancelTripEvent>(_onCancelTrip);
    on<_ReceiveNewRoomEvent>(_onReceiveNewRoom);
  }

  StreamSubscription? _currentTripSub;

  Future<void> _onInitialEvent(
    _InitialEvent event,
    Emitter<DriverFoundState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      emit(state.copyWith(currentTripData: event.currentTrip));

      _newRoom();
      await _currentTripSub?.cancel();

      _currentTripSub =
          observeCurrentTripInstant().listen((currentTripData) async {
        if (currentTripData == null) return;
        add(DriverFoundEvent.listenSocketCurrentTrip(currentTripData));
      });

      emit(state.copyWith(isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  StreamSubscription<RoomsChatHistoryEntity?> _newRoom() {
    return _newRoomSub = observeNewRoomUsecase().listen(
      (newRoom) {
        debugPrint(
            '[DriverFoundBloc] 🔔 observeNewRoomUsecase fired: $newRoom');
        if (newRoom == null) {
          debugPrint('[DriverFoundBloc] ⚠️ newRoom == null → skip emit');
          return;
        }
        add(DriverFoundEvent.receiveNewRoom(newRoom));
      },
      onError: (err, st) {
        debugPrint('[DriverFoundBloc] ❌ Stream error: $err\n$st');
      },
    );
  }

  void _onReceiveNewRoom(
    _ReceiveNewRoomEvent event,
    Emitter<DriverFoundState> emit,
  ) {
    emit(state.copyWith(newRoom: event.newRoom));
  }

  Future<void> _onListenSocketCurrentTrip(_ListenSocketCurrentTripEvent event,
      Emitter<DriverFoundState> emit) async {
    if (event.currentTrip.status == TripStatus.coming) {
      emit(state.copyWith(comingTime: DateTime.now()));
    }
    if (event.currentTrip.status == TripStatus.canceled ||
        event.currentTrip.status == TripStatus.waiting) {
      await Future.delayed(Duration(milliseconds: 500));
      router.pop();
    }

    emit(state.copyWith(currentTripData: event.currentTrip));
  }

  void _onCancelTrip(
    _CancelTripEvent event,
    Emitter<DriverFoundState> emit,
  ) async {
    final tripId = state.currentTripData?.id;

    // ✅ Check tripId trước
    if (tripId == null || tripId.isEmpty) return;
    final CancelReasonType? reasonType = await router.push<CancelReasonType>(
      RideCancelationRoute(tripId: tripId),
    );
    if (reasonType != null) {
      router.pop(reasonType);
    }
  }

  @override
  Future<void> close() async {
    await _newRoomSub?.cancel();
    await _currentTripSub?.cancel();

    return super.close();
  }
}
