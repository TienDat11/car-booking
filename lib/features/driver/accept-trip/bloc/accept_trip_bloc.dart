import 'dart:async';
import 'dart:math';
import 'package:auto_route/auto_route.dart';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/global_socket_utils.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/utils/vn_address_parser.dart';
import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_popup_closed_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/enums/accept_trip_popup_type.dart';
import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/domain/usecases/chat/create_chat_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_new_room_usecase.dart';
import 'package:carbooking/domain/usecases/location/get_current_position_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_reverse_geocode_usecase.dart';
import 'package:carbooking/domain/usecases/notification/notification_on_reload_data.dart';
import 'package:carbooking/domain/usecases/socket/observe_socket_errors.dart';
import 'package:carbooking/domain/usecases/subscription/check_renew_status_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/cancel_trip_deposit.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_trip_deposit.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_trip_deposit_reminder_popup.dart';
import 'package:carbooking/domain/usecases/trip-deposit/skip_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip-history/set_chat_room_id_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_current_trip.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_current_trip_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_trip_instant_popup.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_trip_popup_closed.dart';
import 'package:carbooking/domain/usecases/trip_instant/skip_trip_instant_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_user_location_usecase.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:carbooking/domain/usecases/user/update_is_online_user_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geolocator/geolocator.dart';

part 'accept_trip_event.dart';
part 'accept_trip_state.dart';
part 'accept_trip_bloc.freezed.dart';

class AcceptTripBloc extends BaseBloc<AcceptTripEvent, AcceptTripState> {
  final AppRouter router;
  final GetWalletInfoUsecase getWalletInfoUsecase;
  final ObserveTripInstantPopup observeTripInstantPopup; // ✅ Popup cuốc mới
  final ObserveSocketErrors observeSocketErrors; // ✅ Socket errors
  final ObserveCurrentTripInstant observeCurrentTripInstant; // ✅ Cuốc hiện tại
  final UpdateTripStatusUsecase
      updateTripInstantStatusUsecase; // ✅ Update status
  final SkipTripInstantUsecase skipTripInstantUsecase; // ✅ Skip trip
  final GetAccountProfileUsecase getAccountProfileUsecase; // ✅ User profile
  final GetCurrentPositionUsecase getCurrentPositionUsecase; // ✅ GPS position
  final CancelTripDepositUsecase cancelTripDepositUsecase;
  final UpdateUserLocationUsecase
      updateUserLocationUsecase; // ✅ Update location
  final FetchGoongReverseGeocodeUsecase
      fetchGoongReverseGeocodeUsecase; // ✅ Goong Reverse Geocode
  final CreateChatUsecase createChatUsecase; // ✅ Create chat room
  final ObserveNewRoomUsecase observeNewRoomUsecase; // ✅ Listen new room
  final ObserveTripDepositUsecase observeTripDepositUsecase; // ✅ Trip deposits
  final OnReloadDataUsecase onReloadDataUsecase; // ✅ Reload wallet
  final UpdateIsOnlineUserUsecase updateIsOnlineUserUsecase; // ✅ Online status
  final CheckRenewStatusUsecase checkRenewStatusUsecase; // ✅ Check renew
  final SetChatRoomIdUsecase setChatRoomIdUsecase; // ✅ Set room ID
  final GetCurrentTripInstant getCurrentTripInstant;
  final GetCurrentTripUsecase getCurrentTripUsecase;
  final ObserveTripDepositReminderPopup observeTripDepositReminderPopup;
  final ObserveTripPopupClosed
      observeTripPopupClosed; // ✅ Trip popup closed kill switch

  ///////////////////////////////////////////////////////////////////////////////////
  // 📡 STREAM SUBSCRIPTIONS
  ///////////////////////////////////////////////////////////////////////////////////
  StreamSubscription? _instantPopupSub; // ✅ Popup cuốc mới
  StreamSubscription? _currentTripSub; // ✅ Cuốc hiện tại
  StreamSubscription? _socketErrSub; // ✅ Socket errors
  StreamSubscription? _newRoomSub; // ✅ New chat room
  StreamSubscription? _onReloadSub; // ✅ Reload wallet
  StreamSubscription? _tripDepositPopup;
  StreamSubscription? _tripDeposiRemindertPopup;
  StreamSubscription? _tripPopupClosedSub; // ✅ Trip popup closed kill switch

  /// ✅ TRACKING: TripIds đã xử lý → Không hiển thị popup lại
  final Set<String> _handledTripIds = <String>{};

  AcceptTripBloc({
    required this.router,
    required this.getWalletInfoUsecase,
    required this.observeTripInstantPopup,
    required this.observeSocketErrors,
    required this.observeCurrentTripInstant,
    required this.updateTripInstantStatusUsecase,
    required this.skipTripInstantUsecase,
    required this.getAccountProfileUsecase,
    required this.getCurrentPositionUsecase,
    required this.updateUserLocationUsecase,
    required this.createChatUsecase,
    required this.observeNewRoomUsecase,
    required this.fetchGoongReverseGeocodeUsecase,
    required this.onReloadDataUsecase,
    required this.updateIsOnlineUserUsecase,
    required this.observeTripDepositUsecase,
    required this.checkRenewStatusUsecase,
    required this.setChatRoomIdUsecase,
    required this.getCurrentTripInstant,
    required this.getCurrentTripUsecase,
    required this.observeTripDepositReminderPopup,
    required this.cancelTripDepositUsecase,
    required this.observeTripPopupClosed,
  }) : super(const AcceptTripState()) {
    // ✅ REGISTER tất cả events
    on<_InitialEvent>(_onInitial);
    on<_EnableReceiveTripEvent>(_onEnableReceiveTrip);
    on<_ShowTripPopupEvent>(_onShowTripInstantPopup);
    on<_SkipTripInstantEvent>(onSkipTripInstant);
    on<_OnListenSocketCurrentTrip>(_onListenSocketCurrentTrip);
    on<_UpdateTripStatusEvent>(_onUpdateTripStatus);
    on<_CancelTripEvent>(_onCancelTrip);
    on<_ResetStateEvent>(_resetState);
    on<_CreateRoomEvent>(_createRoom);
    on<_ReceiveNewRoomEvent>(_onReceiveNewRoom);
    on<_ReloadWalletEvent>(_onReloadWallet);
    on<_ListenTripDepositsEvent>(_onListenTripDeposits);
    on<_ListenTripDepositsReminderPopup>(_onSocketTripReminderPopup);
    on<_SkipTripDepositEvent>(_onSkipTripDeposit);
    on<_OnTripPopupClosedReceivedEvent>(_onTripPopupClosedReceived);
    on<_ResetForceCloseFlagEvent>(_onResetForceCloseFlag);
  }

  void _onResetForceCloseFlag(
      _ResetForceCloseFlagEvent event, Emitter<AcceptTripState> emit) {
    if (state.shouldForceClosePopup) {
      emit(state.copyWith(shouldForceClosePopup: false));
    }
  }

  // Load ví + GPS + User + Start tất cả listeners
  Future<void> _onInitial(
    _InitialEvent event,
    Emitter<AcceptTripState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true));

    // 1️⃣ Hủy các listener cũ
    await _onReloadSub?.cancel();
    await _cancelAllListeners();

    // 2️⃣ Đăng ký lại listener reload (wallet,...)
    _onReloadSub = onReloadDataUsecase().listen((isReload) {
      if (isReload) add(AcceptTripEvent.reloadWalletEvent());
    });

    // 3️⃣ Lấy dữ liệu cần thiết song song
    final results = await Future.wait([
      getWalletInfoUsecase(),
      getCurrentPositionUsecase(),
      getAccountProfileUsecase(),
    ]);

    final wallet = results[0] as WalletEntity;
    final pos = results[1] as Position;
    final user = results[2] as UserEntity;

    // Reverse geocode using Goong
    final geocodeResult = await fetchGoongReverseGeocodeUsecase(
      pos.latitude,
      pos.longitude,
    );
    final province = parseVietnameseAddress(geocodeResult.formattedAddress).province;

    // 4️⃣ Cập nhật vị trí user lên server
    await updateUserLocationUsecase(
      pos.latitude,
      pos.longitude,
      province ?? '',
    );

    // 5️⃣ Bật toàn bộ socket listener (trước khi emit request)
    _listenTripDeposits();
    _listenInstantPopup();
    _listenCurrentTrip();
    _listenTripDepositsReminderPopup();
    _listenSocketErrors();
    _listenTripPopupClosed(); // ✅ NEW: Trip popup closed kill switch
    _newRoom();
    try {
      final currentTrip = await getCurrentTripUsecase();
      // Trigger event để cập nhật state và hiển thị UI
      add(AcceptTripEvent.onListenSocketCurrentTrip(currentTrip));
    } catch (e) {
      debugPrint('Failed to fetch current trip on init: $e');
    }

    // 7️⃣ Cập nhật state cuối cùng
    emit(state.copyWith(
      isInitialLoading: false,
      walletEntity: wallet,
      currentPosition: pos,
      province: province,
      userEntity: user,
      isEnableReceiveTrip: user.isOnline,
    ));
  }

  /// ▶️/⏹️ ENABLE TRIP: Bật/tắt nhận cuốc + Update online status
  Future<void> _onEnableReceiveTrip(
      _EnableReceiveTripEvent event, Emitter<AcceptTripState> emit) async {
    final turnOn = !state.isEnableReceiveTrip;
    emit(state.copyWith(
        isEnableReceiveTrip: turnOn, tripInstantPopupData: null));

    if (turnOn) {
      // ✅ BẬT: Check renew + Update online
      try {
        await _updateIsUserOnline(turnOn);
        // final checkStatus = await checkRenewStatusUsecase();
        // emit(state.copyWith(checkStatus: checkStatus));
      } catch (e, stack) {
        await _updateIsUserOnline(false); // ✅ Rollback
        emit(state.copyWith(
            isEnableReceiveTrip: false, errorMessage: e.toString()));
        print('❌ _onEnableReceiveTrip error: $e\n$stack');
      }
    } else {
      // ✅ TẮT: Update offline + Clear handled trips
      await _updateIsUserOnline(false);
      _handledTripIds.clear();
    }
  }

  /// 🗑️ CANCEL ALL: Hủy tất cả stream subscriptions
  Future<void> _cancelAllListeners() async {
    await _instantPopupSub?.cancel();
    await _currentTripSub?.cancel();
    await _socketErrSub?.cancel();
  }

  /// 🆕 SHOW POPUP: Hiển thị popup cuốc Instant
  Future<void> _onShowTripInstantPopup(
      _ShowTripPopupEvent event, Emitter<AcceptTripState> emit) async {
    final popup = event.tripInstantPopupData;
    emit(state.copyWith(tripInstantPopupData: popup)); // ✅ Simple emit
  }

  /// 💰 RELOAD WALLET: Update ví điểm từ notification
  Future<void> _onReloadWallet(
      _ReloadWalletEvent event, Emitter<AcceptTripState> emit) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final wallet = await getWalletInfoUsecase();
      emit(state.copyWith(walletEntity: wallet));
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message));
    }
  }

  /// 📡 CURRENT TRIP: Nhận socket current trip + Auto create room
  Future<void> _onListenSocketCurrentTrip(
      _OnListenSocketCurrentTrip event, Emitter<AcceptTripState> emit) async {
    final currentTrip = event.socketCurrentTripEntity;
    if (currentTrip != null) {
      emit(state.copyWith(currentTripData: currentTrip));
      debugPrint('[current-trip] received: $currentTrip');

      // ✅ COMPLETED: Reset + Reload
      if (currentTrip.status == TripStatus.completed) {
        emit(state.copyWith(tripInstantPopupData: null, errorMessage: ''));
        add(AcceptTripEvent.initial());
      }

      // ✅ CANCELED: Clear state + Close popups
      if (currentTrip.status == TripStatus.canceled) {
        emit(state.copyWith(
          currentTripData: null,
          tripInstantPopupData: null,
          tripDepositReminderPopupData: null,
          errorMessage: '',
        ));
        debugPrint('[TRIP CANCELED] Trip ${currentTrip.id} was canceled');
        
        // Đóng tất cả popups đang mở
        while (router.canPop()) {
          router.pop();
        }
      }

      // ✅ FOUND: Auto create chat room
      if (currentTrip.status == TripStatus.found) {
        add(AcceptTripEvent.createRoom(
          userIds: [
            currentTrip.userPartnerData.userId ?? '',
            currentTrip.userDriverData?.userId ?? ''
          ],
        ));
        debugPrint('[CREATE ROOM] Triggered for tripId=${currentTrip.id}');
      }
    } else {
      emit(state.copyWith(currentTripData: null));
    }
  }

  Future<void> _onSocketTripReminderPopup(
      _ListenTripDepositsReminderPopup event,
      Emitter<AcceptTripState> emit) async {
    final currentTrip = event.socketDepositTripModel;

    if (currentTrip != null) {
      emit(state.copyWith(tripDepositReminderPopupData: currentTrip));
    } else {
      emit(state.copyWith(tripDepositReminderPopupData: null));
    }
  }

  /// ⏭️ SKIP TRIP: Skip cuốc Instant + Mark handled
  Future<void> onSkipTripInstant(
      _SkipTripInstantEvent event, Emitter<AcceptTripState> emit) async {
    final tripId = event.tripId;
    if (tripId.isEmpty) return;
    try {
      await skipTripInstantUsecase(tripId);
      _handledTripIds.add(tripId); // ✅ Mark handled
      emit(state.copyWith(tripInstantPopupData: null));
    } catch (e) {
      debugPrint('Skip trip instant error: $e');
    }
  }

  /// ❌ CANCEL TRIP: Navigate CancelReason → Update CANCELED
  Future<void> _onCancelTrip(
      _CancelTripEvent event, Emitter<AcceptTripState> emit) async {
    final tripId = state.currentTripData?.id;
    if (tripId == null || tripId.isEmpty) return;

    final reason = await router
        .push<CancelReasonType>(RideCancelationRoute(tripId: tripId));
    if (reason != null) {
      await updateTripInstantStatusUsecase(
        tripId: tripId,
        status: TripStatus.canceled,
        cancelReasonType: reason,
      );
      while (router.canPop()) {
        router.pop();
      }
      // Xóa currentTripData và đóng popup/bottom _handleCurrentTripBottomSheet
      emit(state.copyWith(
        currentTripData: null, // Xóa dữ liệu chuyến đi
        tripInstantPopupData: null, // Đóng popup nếu có
        tripDepositReminderPopupData: null, // Đóng popup nhắc nhở
      ));
    }
  }

  /// TRIP DEPOSITS: Update deposits list
  void _onListenTripDeposits(
      _ListenTripDepositsEvent event, Emitter<AcceptTripState> emit) {
    emit(state.copyWith(tripDeposits: event.data));
  }

  /// UPDATE STATUS: Update trip status lên server
  Future<void> _onUpdateTripStatus(
      _UpdateTripStatusEvent event, Emitter<AcceptTripState> emit) async {
    final tripId = event.tripId;
    if (tripId == null || tripId.isEmpty) return;
    try {
      print('[UPDATE STATUS] $tripId -> ${event.tripStatus}');
      if (state.currentTripData?.status == TripStatus.found &&
          state.currentTripData?.type != TripType.INSTANT) {
        await updateTripInstantStatusUsecase(
            tripId: tripId, status: TripStatus.coming);
      }
      await updateTripInstantStatusUsecase(
          tripId: tripId, status: event.tripStatus);
      emit(state.copyWith(tripDepositReminderPopupData: null));
      while (router.canPop()) {
        router.pop();
      }
      debugPrint('[UPDATE STATUS] $tripId -> ${event.tripStatus}');
    } catch (e) {
      debugPrint('[UPDATE] Error: $e');
    }
  }

  /// RESET: Clear tất cả data
  Future<void> _resetState(
      _ResetStateEvent event, Emitter<AcceptTripState> emit) async {
    emit(state.copyWith(
      isInitialLoading: false,
      tripInstantPopupData: null,
      currentTripData: null,
      errorMessage: '',
    ));
  }

  /// 💬 CREATE ROOM: Tạo chat room cho tripf
  Future<void> _createRoom(
      _CreateRoomEvent event, Emitter<AcceptTripState> emit) async {
    try {
      // Set global flags
      GlobalSocketUtils.roomCreatorId = state.userEntity?.id;
      GlobalSocketUtils.creatingTripId = state.tripInstantPopupData?.tripId;

      final request = CreateChatThreadRequest(users: event.userIds);
      await createChatUsecase(request);

      debugPrint('[CREATE ROOM] Request sent');
    } catch (e) {
      debugPrint('[CREATE ROOM] Error: $e');
      GlobalSocketUtils.creatingTripId = null;
      GlobalSocketUtils.roomCreatorId = null;
    }
  }

  /// 📩 NEW ROOM: Nhận new room → Set room ID cho trip
  Future<void> _onReceiveNewRoom(
      _ReceiveNewRoomEvent event, Emitter<AcceptTripState> emit) async {
    final tripId = state.tripInstantPopupData?.tripId;

    if (tripId == null) {
      return;
    }

    // ❌ Nếu trip đang tạo room → skip
    if (GlobalSocketUtils.creatingTripId != tripId) {
      debugPrint('[ACCEPT TRIP] Skip new room: Main is creating');
      return;
    }

    // ❌ Không phải người tạo thì skip
    if (GlobalSocketUtils.roomCreatorId != state.userEntity?.id) {
      debugPrint('[ACCEPT TRIP] Skip new room: not room creator');
      return;
    }

    final newRoom = event.newRoom;
    emit(state.copyWith(room: newRoom));

    try {
      final res = await setChatRoomIdUsecase(tripId, newRoom.id);
      debugPrint('[CHAT ROOM] Set success: $res');
    } catch (e) {
      debugPrint('[CHAT ROOM] Set failed: $e');
    }

    // 🔥 RESET FLAGS
    GlobalSocketUtils.creatingTripId = null;
    GlobalSocketUtils.roomCreatorId = null;
  }

  Future<void> _onSkipTripDeposit(
      _SkipTripDepositEvent event, Emitter<AcceptTripState> emit) async {
    try {
      final tripId = event.tripId;
      await cancelTripDepositUsecase(tripId);
      // ✅ CLEAR STATE NGAY LẬP TỨC
      emit(state.copyWith(
        tripDepositReminderPopupData: null,
        currentTripData: null,
      ));
      while (router.canPop()) {
        router.pop();
      }
    } catch (e) {
      print('failure skip trip deposit: $e');
    }
  }

  Future<void> _onTripPopupClosedReceived(_OnTripPopupClosedReceivedEvent event,
      Emitter<AcceptTripState> emit) async {
    final popupClosedData = event.popupClosedData;

    if (!popupClosedData.isTripTakenByAnother) return;

    final closedTripId = popupClosedData.tripId;
    debugPrint('[POPUP CLOSED] Trip taken by another driver: $closedTripId');

    bool foundAndClosedPopup = false;

    final currentInstantTripId = state.tripInstantPopupData?.tripId;
    debugPrint(
        '[POPUP CLOSED] Checking instant popup: currentTripId=$currentInstantTripId, closedTripId=$closedTripId');

    if (currentInstantTripId == closedTripId && currentInstantTripId != null) {
      debugPrint(
          '[POPUP CLOSED] ✅ TripId matched - closing instant trip popup');
      emit(state.copyWith(
        tripInstantPopupData: null,
        shouldForceClosePopup: true,
      ));
      foundAndClosedPopup = true;
    }

    final currentDepositTripId = state.tripDepositReminderPopupData?.id;
    if (currentDepositTripId == closedTripId && currentDepositTripId != null) {
      emit(state.copyWith(tripDepositReminderPopupData: null));
      foundAndClosedPopup = true;
      debugPrint(
          '[POPUP CLOSED] ✅ Closed deposit reminder popup: $closedTripId');
    }

    final currentTripId = state.currentTripData?.id;
    if (currentTripId == closedTripId && currentTripId != null) {
      if (state.currentTripData?.userDriverData?.userId !=
          state.userEntity?.id) {
        emit(state.copyWith(currentTripData: null));
        foundAndClosedPopup = true;
        debugPrint(
            '[POPUP CLOSED] ✅ Closed other driver\'s current trip: $closedTripId');
        while (router.canPop()) {
          router.pop();
        }
      }
    }

    final updatedDeposits = state.tripDeposits
        .where((deposit) => deposit.id != closedTripId)
        .toList();
    if (updatedDeposits.length != state.tripDeposits.length) {
      emit(state.copyWith(tripDeposits: updatedDeposits));
      foundAndClosedPopup = true;
      debugPrint('[POPUP CLOSED] ✅ Removed from deposits list: $closedTripId');
    }

    if (foundAndClosedPopup) {
      _handledTripIds.add(closedTripId);
      if (state.isEnableReceiveTrip) {
        ToastUtils.showTripTakenByOther();
        debugPrint(
            '[POPUP CLOSED] 👋 Shown notification to user - can receive new trips now');
      }
    } else {
      debugPrint(
          '[POPUP CLOSED] ℹ️ No active popup found for trip: $closedTripId');
    }
  }

  ///////////////////////////////////////////////////////////////////////////////////
  // 📡 SOCKET LISTENERS (EXTENSION)
  ///////////////////////////////////////////////////////////////////////////////////
  @override
  Future<void> close() async {
    // ✅ CANCEL tất cả subscriptions
    await _cancelAllListeners();
    await _instantPopupSub?.cancel();
    await _socketErrSub?.cancel();
    await _currentTripSub?.cancel();
    await _newRoomSub?.cancel();
    await _onReloadSub?.cancel();
    await _tripDepositPopup?.cancel();
    await _tripDeposiRemindertPopup?.cancel();
    await _tripPopupClosedSub?.cancel(); // ✅ Cleanup popup closed subscription
    _handledTripIds.clear();
    return super.close();
  }
}

extension AcceptTripBlocExtension on AcceptTripBloc {
  /// 🆕 LISTEN INSTANT POPUP: Socket popup cuốc mới + Check handled
  void _listenInstantPopup() {
    _instantPopupSub?.cancel(); // ✅ Avoid duplicate

    _instantPopupSub = observeTripInstantPopup().listen((popup) {
      try {
        if (popup == null || popup.tripId.isEmpty) return;

        if (_handledTripIds.contains(popup.tripId)) {
          debugPrint('[popup-check] skip handled: ${popup.tripId}');
          return;
        }

        add(AcceptTripEvent.showTripInstantPopup(popup)); // ✅ Trigger popup
      } catch (err, st) {
        debugPrint('[popup] error: $err\n$st');
      }
    });
  }

  /// 📡 LISTEN CURRENT TRIP: Socket cuốc hiện tại
  void _listenCurrentTrip() {
    _currentTripSub?.cancel(); // ✅ Avoid duplicate

    _currentTripSub = observeCurrentTripInstant().listen((currentTripData) {
      try {
        if (currentTripData == null) return;

        add(AcceptTripEvent.onListenSocketCurrentTrip(currentTripData));
        LogUtils.printLongDebug('[current-trip] received: $currentTripData');
      } catch (err, st) {
        debugPrint('[current-trip] error: $err\n$st');
      }
    });
  }

  /// ⚠️ LISTEN SOCKET ERRORS: Show toast errors
  void _listenSocketErrors() {
    _socketErrSub?.cancel(); // ✅ Avoid duplicate
    _socketErrSub = observeSocketErrors().listen((e) {
      ToastUtils.showError(e.message); // ✅ Show error toast
    });
  }

  /// 💳 LISTEN TRIP DEPOSITS: Update deposits
  void _listenTripDeposits() {
    _tripDepositPopup?.cancel();
    _tripDepositPopup = observeTripDepositUsecase().listen((e) {
      add(AcceptTripEvent.listenTripDeposits(e));
    });
  }

  void _listenTripDepositsReminderPopup() {
    _tripDeposiRemindertPopup?.cancel();
    _tripDeposiRemindertPopup = observeTripDepositReminderPopup().listen((e) {
      add(AcceptTripEvent.listenTripDepositsReminderPopup(e));
    });
  }

  void _listenTripPopupClosed() {
    _tripPopupClosedSub?.cancel();

    _tripPopupClosedSub = observeTripPopupClosed().listen((popupClosedData) {
      try {
        if (!popupClosedData.isValid) return;

        debugPrint(
            '[POPUP CLOSED] Received: tripId=${popupClosedData.tripId}, status=${popupClosedData.popupStatus}');

        add(AcceptTripEvent.onTripPopupClosedReceived(popupClosedData));
      } catch (err, st) {
        debugPrint('[POPUP CLOSED] error: $err\n$st');
      }
    });
  }

  /// 🌐 UPDATE ONLINE: Update isOnline lên server
  Future<void> _updateIsUserOnline(bool isOnline) async {
    final userId = state.userEntity?.id;
    if (userId != null) {
      await updateIsOnlineUserUsecase(isOnline, userId);
    }
  }

  /// 💬 NEW ROOM STREAM: Listen new chat room
  StreamSubscription<RoomsChatHistoryEntity?> _newRoom() {
    return _newRoomSub = observeNewRoomUsecase().listen((newRoom) {
      if (newRoom == null) return;

      // ✅ Skip nếu room này đã nhận
      if (state.room?.id == newRoom.id) {
        debugPrint('[NEW ROOM] Duplicate, skip: ${newRoom.id}');
        return;
      }

      add(AcceptTripEvent.receiveNewRoom(newRoom));
    });
  }
}
