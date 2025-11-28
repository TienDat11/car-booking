import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/utils/trip_utils.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/usecases/chat/observe_new_room_usecase.dart';

import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';

part 'driver_finding_event.dart';
part 'driver_finding_state.dart';
part 'driver_finding_bloc.freezed.dart';

class DriverFindingBloc
    extends BaseBloc<DriverFindingEvent, DriverFindingState> {
  final ObserveCurrentTripInstant observeCurrentTripInstant;
  final AppRouter router;

  final UpdateTripStatusUsecase updateTripInstantStatusUsecase;
  final GetTripDetailUsecase getTripDetailUsecase;
  final ObserveNewRoomUsecase observeNewRoomUsecase;

  StreamSubscription? _newRoomSub;

  StreamSubscription<SocketCurrentTripEntity?>? _currentTripSub;

  DriverFindingBloc(
      {required this.observeCurrentTripInstant,
      required this.router,
      required this.updateTripInstantStatusUsecase,
      required this.getTripDetailUsecase,
      required this.observeNewRoomUsecase})
      : super(const DriverFindingState()) {
    on<_InitialEvent>(_onInitialEvent);
    on<_UpdateTripCurrent>(_onUpdateTripCurrent);
    on<_CancelTripEvent>(_onCancelTrip);
    on<_ReceiveNewRoomEvent>(_onReceiveNewRoom);
  }

  Future<void> _onInitialEvent(
    _InitialEvent event,
    Emitter<DriverFindingState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: '',
    ));

    try {
      final tripDetail = await getTripDetailUsecase(event.tripId);
      emit(state.copyWith(tripDetail: tripDetail, isLoading: false));
      _newRoom();

      await _currentTripSub?.cancel();

      _currentTripSub = observeCurrentTripInstant().listen(
        (trip) {
          LogUtils.printLongDebug('DriverFidingBloc $trip');
          if (trip != null && !isClosed) {
            add(DriverFindingEvent.updateTripCurrent(trip));
          }
        },
        onError: (error, _) {
          emit(state.copyWith(
            errorMessage: 'Không thể theo dõi chuyến đi: $error',
            isLoading: false,
          ));
        },
      );

      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: 'Khởi tạo thất bại: $e',
        isLoading: false,
      ));
    }
  }

  void _onReceiveNewRoom(
    _ReceiveNewRoomEvent event,
    Emitter<DriverFindingState> emit,
  ) {
    emit(state.copyWith(newRoom: event.newRoom));
  }

  Future<void> _onUpdateTripCurrent(
    _UpdateTripCurrent event,
    Emitter<DriverFindingState> emit,
  ) async {
    try {
      final trip = event.currentTrip;
      emit(state.copyWith(
        tripStatus: trip.status,
        currentTrip: trip,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: 'Cập nhật trạng thái chuyến đi thất bại: $e',
        isLoading: false,
      ));
    }
  }

  Future<void> _onCancelTrip(
    _CancelTripEvent event,
    Emitter<DriverFindingState> emit,
  ) async {
    final tripId = state.tripDetail?.id;
    if (tripId == null || tripId.isEmpty) return;

    try {
      final reasonType = await router.push<CancelReasonType>(
        RideCancelationRoute(tripId: tripId),
      );

      if (reasonType != null) {
        await TripUtils.cancelTrip(tripId: tripId, reasonType: reasonType);
      }
    } catch (e) {
      if (e is AppException) {
        ToastUtils.showError(e.message);
      }
      emit(state.copyWith(errorMessage: 'Hủy chuyến thất bại: $e'));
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
        add(DriverFindingEvent.receiveNewRoom(newRoom));
      },
      onError: (err, st) {
        debugPrint('[DriverFoundBloc] ❌ Stream error: $err\n$st');
      },
    );
  }

  @override
  Future<void> close() async {
    await _currentTripSub?.cancel();
    _currentTripSub = null;
    await _newRoomSub?.cancel();
    return super.close();
  }
}
