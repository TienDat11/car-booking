// Package imports:
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';

import 'package:carbooking/domain/usecases/trip-history/get_booking_activity_history.dart';
import 'package:carbooking/domain/usecases/trip-history/get_schedule_rides_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';

part 'activity_history_event.dart';
part 'activity_history_state.dart';
part 'activity_history_bloc.freezed.dart';

class ActivityHistoryBloc
    extends BaseBloc<ActivityHistoryEvent, ActivityHistoryState> {
  final GetScheduleRidesUsecase getScheduleRidesUsecase;
  final GetBookingHistoryUsecase getBookingHistoryUsecase;
  final GetAccountProfileUsecase getAccountProfileUsecase;
  final ObserveCurrentTripInstant observeCurrentTripInstant;

  static const int _firstLimit = 5;
  static const int _moreLimit = 8;
  static const int _firstLimitSchedules = 2;
  static const int _moreLimitSchedules = 3;

  int _historyOffset = 0;
  bool _hasMoreHistory = true;

  int _scheduledOffset = 0;
  bool _hasMoreScheduled = true;

  ActivityHistoryBloc({
    required this.getScheduleRidesUsecase,
    required this.getBookingHistoryUsecase,
    required this.getAccountProfileUsecase,
    required this.observeCurrentTripInstant,
  }) : super(ActivityHistoryState()) {
    on<Initial>(_onInitial);
    on<LoadMoreHistoryEvent>(_onLoadMoreHistoryEvent);
    on<LoadMoreScheduledEvent>(_onLoadMoreScheduledEvent);
  }

  StreamSubscription? _tripSubscription;

  Future<void> _onInitial(
    Initial event,
    Emitter<ActivityHistoryState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true, isLoading: true));
    try {
      final userInfo = await getAccountProfileUsecase();
      final currentUserId = userInfo.id;

      _historyOffset = 0;
      _hasMoreHistory = true;

      _scheduledOffset = 0;
      _hasMoreScheduled = true;

      // Fetch thêm 1 item để check hasMore
      final scheduleRides = await getScheduleRidesUsecase(
        limit: _firstLimitSchedules + 1, // Thêm 1
        offset: _scheduledOffset,
      );

      final bookingHistory = await getBookingHistoryUsecase(
        limit: _firstLimit + 1, // Thêm 1
        offset: _historyOffset,
      );

      final updatedTrips = _mapTripsWithType(bookingHistory, currentUserId);

      // Kiểm tra hasMore và chỉ lấy đúng số lượng cần hiển thị
      _hasMoreScheduled = scheduleRides.length > _firstLimitSchedules;
      final displaySchedules = _hasMoreScheduled
          ? scheduleRides.take(_firstLimitSchedules).toList()
          : scheduleRides;

      _hasMoreHistory = bookingHistory.length > _firstLimit;
      final displayHistory = _hasMoreHistory
          ? updatedTrips.take(_firstLimit).toList()
          : updatedTrips;

      final sortedSchedules = _sortTrips(displaySchedules);
      final sortedHistory = _sortTrips(displayHistory);

      _scheduledOffset += displaySchedules.length;
      _historyOffset += displayHistory.length;

      _tripSubscription?.cancel();
      _tripSubscription = observeCurrentTripInstant().listen((trip) async {
        if (trip?.status != null && trip!.status == TripStatus.completed) {
          add(const ActivityHistoryEvent.loadMoreHistory());
        }
      });

      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        user: userInfo,
        scheduleRides: sortedSchedules,
        bookingHistory: sortedHistory,
        hasMoreScheduled: _hasMoreScheduled,
        hasMoreHistory: _hasMoreHistory,
      ));
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
        isLoading: false,
      ));
    }
  }

  Future<void> _onLoadMoreScheduledEvent(
    LoadMoreScheduledEvent event,
    Emitter<ActivityHistoryState> emit,
  ) async {
    if (state.isLoadingScheduled || !_hasMoreScheduled) return;

    emit(state.copyWith(isLoadingScheduled: true));

    try {
      final newSchedules = await getScheduleRidesUsecase(
        limit: _moreLimitSchedules + 1, // Thêm 1
        offset: _scheduledOffset,
      );

      _hasMoreScheduled = newSchedules.length > _moreLimitSchedules;
      final displaySchedules = _hasMoreScheduled
          ? newSchedules.take(_moreLimitSchedules).toList()
          : newSchedules;

      _scheduledOffset += displaySchedules.length;

      final merged = [...state.scheduleRides, ...displaySchedules];
      final sortedMerged = _sortTrips(merged);

      emit(state.copyWith(
        isLoadingScheduled: false,
        scheduleRides: sortedMerged,
        hasMoreScheduled: _hasMoreScheduled,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoadingScheduled: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onLoadMoreHistoryEvent(
    LoadMoreHistoryEvent event,
    Emitter<ActivityHistoryState> emit,
  ) async {
    if (state.isLoading || !_hasMoreHistory) return;

    emit(state.copyWith(isLoading: true));

    try {
      final bookingHistory = await getBookingHistoryUsecase(
        limit: _moreLimit,
        offset: _historyOffset,
      );

      final currentUserId = state.user?.id ?? '';
      final updatedTrips = _mapTripsWithType(bookingHistory, currentUserId);

      _historyOffset += bookingHistory.length;
      _hasMoreHistory = bookingHistory.length == _moreLimit;

      final merged = [...state.bookingHistory, ...updatedTrips];
      final sortedMerged = _sortTrips(merged);

      emit(state.copyWith(
        isLoading: false,
        bookingHistory: sortedMerged,
        hasMoreHistory: _hasMoreHistory,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  List<BookingActivityHistoryEntity> _mapTripsWithType(
    List<BookingActivityHistoryEntity> trips,
    String currentUserId,
  ) {
    return trips.map((trip) {
      final userPartnerId = trip.tripId.userPartner;

      if (userPartnerId == currentUserId) {
        return trip.copyWith(
          type: WalletTransactionType.BOOKING,
          displayStatus: trip.tripId.status,
        );
      }

      final assignment = trip.tripId.listTripAssignment.firstWhere(
        (a) => a.driverId == currentUserId,
      );

      return trip.copyWith(
        type: WalletTransactionType.DRIVE,
        displayStatus: assignment.status,
      );
    }).toList();
  }

  List<BookingActivityHistoryEntity> _sortTrips(
    List<BookingActivityHistoryEntity> trips,
  ) {
    final sorted = [...trips];
    sorted.sort((a, b) {
      return b.tripId.dateStart.compareTo(a.tripId.dateStart);
    });
    return sorted;
  }

  @override
  Future<void> close() async {
    await _tripSubscription?.cancel();
    return super.close();
  }
}
