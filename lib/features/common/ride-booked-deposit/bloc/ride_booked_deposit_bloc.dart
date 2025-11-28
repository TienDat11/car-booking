// Dart imports:
import 'dart:async';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/utils/trip_utils.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';

import 'package:carbooking/domain/entities/booking/tour_booking_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';

import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/notification_utils.dart';

part 'ride_booked_deposit_event.dart';
part 'ride_booked_deposit_state.dart';
part 'ride_booked_deposit_bloc.freezed.dart';

class RideBookedDepositBloc
    extends BaseBloc<RideBookedDepositEvent, RideBookedDepositState> {
  final AppRouter router;
  final ObserveCurrentTripInstant observeCurrentTrip;
  final GetTripDetailUsecase getTripDetailUsecase;
  RideBookedDepositBloc(
    this.router,
    this.getTripDetailUsecase,
    this.observeCurrentTrip,
  ) : super(RideBookedDepositState()) {
    on<_Initial>(onInitial);
    on<_CancelTripEvent>(_onCancelTrip);
  }
  StreamSubscription? _currentTripSub;

  FutureOr<void> onInitial(
      _Initial event, Emitter<RideBookedDepositState> emit) async {
    emit(state.copyWith(isLoading: true));
    final result = await getTripDetailUsecase(event.tripId);
    _currentTripSub?.cancel();
    _currentTripSub = observeCurrentTrip().listen(
      (event) {
        if (event?.id != null) {
          add(RideBookedDepositEvent.initial(event!.id));
        }
      },
    );
    emit(state.copyWith(tripDetailModel: result, isLoading: false));
  }

  void _onCancelTrip(
    _CancelTripEvent event,
    Emitter<RideBookedDepositState> emit,
  ) async {
    final tripId = state.tripDetailModel?.id;

    // Check tripId trước
    if (tripId == null || tripId.isEmpty) return;

    try {
      final CancelReasonType? reasonType = await router.push<CancelReasonType>(
        RideCancelationRoute(tripId: tripId),
      );

      if (reasonType != null) {
        await TripUtils.cancelTrip(tripId: tripId, reasonType: reasonType);
        ToastUtils.showCancelTripDialog();
      }
    } catch (e) {
      if (e is AppException) {
        ToastUtils.showError(e.message); // Hiển thị lỗi cụ thể từ AppException
      } else {
        ToastUtils.showError('Hủy chuyến thất bại: $e'); // Lỗi chung
      }
      emit(state.copyWith(errorMessage: 'Hủy chuyến thất bại: $e'));
    }
  }

  @override
  Future<void> close() async {
    await _currentTripSub?.cancel();

    return super.close();
  }
}
