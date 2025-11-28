import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/domain/usecases/socket/observe_socket_errors.dart';
import 'package:carbooking/domain/usecases/trip-deposit/get_list_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/show_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'available_deposit_trip_event.dart';
part 'available_deposit_trip_state.dart';
part 'available_deposit_trip_bloc.freezed.dart';

class AvailableDepositTripBloc
    extends BaseBloc<AvailableDepositTripEvent, AvailableDepositTripState> {
  final ShowTripDepositUsecase showTripDepositUsecase;
  final GetListTripDepositUsecase getListTripDepositUsecase;
  final UpdateTripStatusUsecase updateTripInstantStatusUsecase;
  final ObserveCurrentTripInstant observeCurrentTrip;
  final ObserveSocketErrors observeSocketErrors;


  AvailableDepositTripBloc(
      this.showTripDepositUsecase,
      this.getListTripDepositUsecase,
      this.updateTripInstantStatusUsecase,
      this.observeSocketErrors,
      this.observeCurrentTrip)
      : super(AvailableDepositTripState()) {
    on<_InitialEvent>(_onInitialEvent);
    on(_onListenTripDepositList);
    on(_onAcceptTrip);
    on(_onSelectTripType);
  }

  StreamSubscription? listTripDeposit;
  StreamSubscription? _currentTrip;
  StreamSubscription? _socketErrors;

  Future<void> _onInitialEvent(
      _InitialEvent event, Emitter<AvailableDepositTripState> emit) async {
    emit(state.copyWith(isLoading: true));
    await showTripDepositUsecase(limit: 0, offset: 0);
    emit(state.copyWith(isLoading: false));
    listTripDeposit?.cancel();
    listTripDeposit = getListTripDepositUsecase(10, 0).listen((data) {
      print('listTripDeposit: $data');
      add(AvailableDepositTripEvent.listenTripDepositList(data));
    });
    _socketErrors?.cancel();
    _socketErrors = observeSocketErrors().listen((error) {
      ToastUtils.showError(error.message);
    });
    _currentTrip?.cancel();
    _currentTrip = observeCurrentTrip().listen((data) {
      if (data != null && data.status == TripStatus.looking) {
        ToastUtils.showSuccess(
            'Bạn đã nhânh thành công cuốc ${data.dropoffLocation.address}');
        add(AvailableDepositTripEvent.initial());
      }
    });
  }

  Future<void> _onListenTripDepositList(_ListenTripDepositListEvent event,
      Emitter<AvailableDepositTripState> emit) async {
    final fullList = event.listTripDeposit;
    List<SocketDepositTripModel> filteredList;
    switch (state.tripType) {
      case TripType.NONE:
        filteredList = fullList;
        break;
      case TripType.TOUR:
        filteredList = fullList
            .where((element) => element.type == TripType.TOUR.value)
            .toList();
        break;
      case TripType.AIRPORT:
        filteredList = fullList
            .where((element) => element.type == TripType.AIRPORT.value)
            .toList();
        break;
      case TripType.INSTANT:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
    emit(state.copyWith(
      fullListTripDeposit: fullList,
      listTripDeposit: filteredList,
      isLoading: false,
    ));
  }

  Future<void> _onAcceptTrip(
      _AcceptripEvent event, Emitter<AvailableDepositTripState> emit) async {
    print(event.trip);
    try {

      await updateTripInstantStatusUsecase(
          status: TripStatus.looking, tripId: event.trip.id ?? '');

      emit(state.copyWith(trip: event.trip));

    } on AppException catch (e) {
      ToastUtils.showError(e.message);
    }
  }

  Future<void> _onSelectTripType(
      _SelectTripType event, Emitter<AvailableDepositTripState> emit) async {
    emit(state.copyWith(tripType: event.type));
    final fullList = state.fullListTripDeposit;
    List<SocketDepositTripModel> filteredList;
    switch (event.type) {
      case TripType.NONE:
        filteredList = fullList;
        break;
      case TripType.TOUR:
        filteredList =
            fullList.where((element) => element.type == 'tour').toList();
        break;
      case TripType.AIRPORT:
        filteredList =
            fullList.where((element) => element.type == 'airport').toList();
        break;
      case TripType.INSTANT:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
    emit(state.copyWith(listTripDeposit: filteredList));
  }

  @override
  Future<void> close() async {
    listTripDeposit?.cancel();
    _socketErrors?.cancel();
    _currentTrip?.cancel();
    return super.close();
  }
}
