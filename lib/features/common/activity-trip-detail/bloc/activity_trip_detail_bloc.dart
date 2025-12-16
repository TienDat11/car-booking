import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/global_socket_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/utils/trip_utils.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/usecases/chat/create_chat_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_new_room_usecase.dart';
import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:carbooking/domain/usecases/trip-history/set_chat_room_id_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_trip_instants_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_trip_detail_event.dart';
part 'activity_trip_detail_state.dart';
part 'activity_trip_detail_bloc.freezed.dart';

class ActivityTripDetailBloc
    extends BaseBloc<ActivityTripDetailEvent, ActivityTripDetailState> {
  final GetTripDetailUsecase getTripInstantsUsecase;
  final GetAccountProfileUsecase getAccountProfileUsecase;
  final ObserveCurrentTripInstant observeCurrentTrip;
  final CreateChatUsecase createChatUsecase;
  final SetChatRoomIdUsecase setChatRoomIdUsecase;
  final ObserveNewRoomUsecase observeNewRoomUsecase;
  final AppRouter router;

  StreamSubscription? _newRoomSub;

  ActivityTripDetailBloc(
      this.getTripInstantsUsecase,
      this.getAccountProfileUsecase,
      this.observeCurrentTrip,
      this.router,
      this.createChatUsecase,
      this.observeNewRoomUsecase,
      this.setChatRoomIdUsecase)
      : super(ActivityTripDetailState()) {
    on(_onInitial);
    on(_createRoom);
    on(_onReceiveNewRoom);
    on(_onCancelTrip);
  }

  StreamSubscription? _currentTripSub;

  Future<void> _onInitial(
    _Initial event,
    Emitter<ActivityTripDetailState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      emit(state.copyWith(isLoading: true));
      final userInfo = await getAccountProfileUsecase();
      final currentUserId = userInfo.id;
      final tripInstants = await getTripInstantsUsecase(event.tripId);
      print(tripInstants);
      _newRoom();
      _currentTripSub?.cancel();
      _currentTripSub = observeCurrentTrip().listen(
        (event) {
          if (event?.id != null) {
            add(ActivityTripDetailEvent.initial(event!.id));
          }
        },
      );
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        currentUserId: currentUserId,
        tripDetail: tripInstants,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }

  Future<void> _createRoom(
    _CreateRoomEvent event,
    Emitter<ActivityTripDetailState> emit,
  ) async {
    try {
      GlobalSocketUtils.creatingTripId = state.tripDetail?.id;

      emit(state.copyWith(
        isCreatingRoom: true,
        roomCreatorId: state.currentUserId,
      ));
      final request =
          CreateChatThreadRequest(users: event.userIds, tripId: event.tripId);
      await createChatUsecase(request);
      debugPrint('[CHAT ROOM] 🚀 Create room request sent');
    } catch (e) {
      debugPrint('[CHAT ROOM] ❌ Create room error: $e');
      emit(state.copyWith(isCreatingRoom: false));
      GlobalSocketUtils.creatingTripId = null;
    }
  }

  // 📩 NEW ROOM: Nhận new room → Set room ID cho trip (chỉ nếu là creator)
  Future<void> _onReceiveNewRoom(
    _ReceiveNewRoomEvent event,
    Emitter<ActivityTripDetailState> emit,
  ) async {
    final trip = state.tripDetail;
    final newRoom = event.newRoom;

    if (trip == null) {
      debugPrint('[CHAT ROOM] No active trip -> ignore');
      return;
    }

    final tripId = trip.id;
    if (tripId == null) {
      debugPrint('[CHAT ROOM] Trip has no id -> ignore');
      return;
    }

    // ❗ Socket global nhưng Bloc này chỉ nhận room của trip này
    if (newRoom.tripId != tripId) {
      debugPrint('[CHAT ROOM] Room belongs to another trip -> ignore');
      return;
    }

    final updatedTrip = trip.copyWith(chatId: newRoom.id);

    final isCreator =
        state.isCreatingRoom && state.roomCreatorId == state.currentUserId;

    // 👉 Non-creator: chỉ update state
    if (!isCreator) {
      emit(state.copyWith(
        tripDetail: updatedTrip,
        isCreatingRoom: false,
      ));
      return;
    }

    // 👉 Creator: set chat room ID + navigate
    try {
      await setChatRoomIdUsecase(tripId, newRoom.id);

      emit(state.copyWith(
        tripDetail: updatedTrip,
        isCreatingRoom: false,
      ));

      router.push(ChatDetailRoute(roomId: newRoom.id));
    } catch (e) {
      emit(state.copyWith(isCreatingRoom: false));
      debugPrint('[CHAT ROOM] Set chat room failed: $e');
    } finally {
      GlobalSocketUtils.creatingTripId = null;
    }
  }

  // 💬 NEW ROOM STREAM: Listen new chat room
  StreamSubscription<RoomsChatHistoryEntity?> _newRoom() {
    return _newRoomSub = observeNewRoomUsecase().listen((newRoom) {
      if (newRoom == null) return;

      // ✅ Skip nếu room này đã nhận
      if (state.room?.id == newRoom.id) {
        debugPrint('[NEW ROOM] Duplicate, skip: ${newRoom.id}');
        return;
      }
      add(ActivityTripDetailEvent.receiveNewRoom(newRoom));
    });
  }

  Future<void> _onCancelTrip(
    _CancelTripEvent event,
    Emitter<ActivityTripDetailState> emit,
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

  @override
  Future<void> close() async {
    _currentTripSub?.cancel();
    await _newRoomSub?.cancel();
    return super.close();
  }
}
