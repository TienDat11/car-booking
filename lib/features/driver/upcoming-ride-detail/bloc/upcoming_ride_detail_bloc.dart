import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'upcoming_ride_detail_event.dart';
part 'upcoming_ride_detail_state.dart';
part 'upcoming_ride_detail_bloc.freezed.dart';

class UpcomingRideDetailBloc
    extends BaseBloc<UpcomingRideDetailEvent, UpcomingRideDetailState> {
  final AppRouter router;
  final GetTripDetailUsecase getTripDetailUsecase;

  UpcomingRideDetailBloc(this.getTripDetailUsecase, this.router)
      : super(UpcomingRideDetailState()) {
    on<InitialEvent>(_onInitial);
    on<ContactCustomerEvent>(_onContactCustomer);
    on<CancelTripEvent>(_onCancelTrip);
    on<ArrivedEvent>(_onArrived);
  }

  Future<void> _onInitial(
      InitialEvent event, Emitter<UpcomingRideDetailState> emit) async {
    try {
      emit(state.copyWith(isInitialLoading: true));
      final tripDetail = await getTripDetailUsecase(event.id);
      emit(state.copyWith(
        isInitialLoading: false,
        tripDetail: tripDetail,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message));
    }
  }

  Future<void> _onContactCustomer(
      ContactCustomerEvent event, Emitter<UpcomingRideDetailState> emit) async {
    // TODO: Gọi điện hoặc liên hệ với khách hàng
  }

  Future<void> _onCancelTrip(
      CancelTripEvent event, Emitter<UpcomingRideDetailState> emit) async {
    router.push(CancelTripRoute());
  }

  Future<void> _onArrived(
      ArrivedEvent event, Emitter<UpcomingRideDetailState> emit) async {
    // router.pop<DriverTripStatusType>(DriverTripStatusType.arrived);
  }
}
