import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/constants/constants.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/utils/dialer_utils.dart';
import 'package:carbooking/core/utils/notification_sound_utils.dart';
import 'package:carbooking/core/utils/url_launcher_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottom-sheet/app_bottom_sheet.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_circle_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/card/overlay_card_widget.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/custom_timer_badge.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/common/single_location_widget.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/map/goong_map_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/enums/accept_trip_popup_type.dart';
import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/features/driver/accept-trip/bloc/accept_trip_bloc.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/admin_ride_now_popup.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/driver_new_ride_now_popup.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/on_going_pickup_popup.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/up_coming_ride_detai_widget.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/waiting_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

@RoutePage()
class AcceptTripScreen extends StatefulWidget {
  const AcceptTripScreen({super.key});

  @override
  State<AcceptTripScreen> createState() => _AcceptTripScreenState();
}

class _AcceptTripScreenState extends State<AcceptTripScreen> {
  late AcceptTripBloc _bloc;
  String? _currentShownTripId;
  TripStatus? _lastHandledTripStatus;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<AcceptTripBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AcceptTripEvent.initial());
    });
  }

  @override
  void dispose() {
    _currentShownTripId = null;
    _lastHandledTripStatus = null;
    super.dispose();
    _bloc.close();
  }

  void _handleTripState(AcceptTripState state) {
    if (!_isReceiveTripEnabled(state)) return;

    _handleNewTripPopup(state);
    _handleCurrentTripBottomSheet(state);
    _handleTripDeposit(state);
  }

  void _forceCloseAllBottomSheets() {
    if (!mounted) return;

    debugPrint('[FORCE CLOSE]  Force closing all bottom sheets...');

    final didPop = _tryPopBottomSheet();

    if (!didPop) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _tryPopBottomSheet();
      });
    }
  }
  
  bool _tryPopBottomSheet() {
    if (!mounted) return false;

    debugPrint('[FORCE CLOSE] Trying to pop bottom sheet...');

    try {
      if (context.router.canPop()) {
        context.router.pop();
        debugPrint('[FORCE CLOSE]  Popped via context.router');
        return true;
      }
    } catch (e) {
      debugPrint('[FORCE CLOSE] context.router failed: $e');
    }

    try {
      final navigator = Navigator.of(context, rootNavigator: false);
      if (navigator.canPop()) {
        navigator.pop();
        debugPrint('[FORCE CLOSE]  Popped via local navigator');
        return true;
      }
    } catch (e) {
      debugPrint('[FORCE CLOSE] Local navigator failed: $e');
    }

    try {
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      if (rootNavigator.canPop()) {
        rootNavigator.pop();
        debugPrint('[FORCE CLOSE]  Popped via root navigator');
        return true;
      }
    } catch (e) {
      debugPrint('[FORCE CLOSE] Root navigator failed: $e');
    }

    try {
      Navigator.of(context).maybePop();
      debugPrint('[FORCE CLOSE] Called maybePop');
      return true;
    } catch (e) {
      debugPrint('[FORCE CLOSE] maybePop failed: $e');
    }

    return false;
  }
  
  bool _isReceiveTripEnabled(AcceptTripState state) {
    if (!state.isEnableReceiveTrip) {
      debugPrint('Receive trip mode is disabled');
      return false;
    }
    return true;
  }

  void _handleNewTripPopup(AcceptTripState state) {
    final popupData = state.tripInstantPopupData;
    if (popupData == null ||
        popupData.vehicleType != state.userEntity?.vehicleType) {
      return;
    }

    _showNewTripPopUp(state);
  }

  void _handleTripDeposit(AcceptTripState state) {
    if (state.tripDepositReminderPopupData != null) {
      _buildTripDepositReminderPopup(state);
    }
  }

  void _handleCurrentTripBottomSheet(AcceptTripState state) {
    final currentTrip = state.currentTripData;
    final userId = state.userEntity?.id;
    if (currentTrip == null ||
        currentTrip.id.isEmpty ||
        currentTrip.userDriverData?.userId != userId) {
      _currentShownTripId = null;
      return;
    }

    final tripStatus = currentTrip.status;
    
    if (tripStatus != TripStatus.found) {
      _currentShownTripId = null;
      _lastHandledTripStatus = null;
    } else if (_currentShownTripId == currentTrip.id && 
               _lastHandledTripStatus == TripStatus.found) {
      return;
    }

    switch (tripStatus) {
      case TripStatus.found:
        _currentShownTripId = currentTrip.id;
        _lastHandledTripStatus = TripStatus.found;
        final timeWarning = state.currentTripData?.timeWarning?.toLocal();
        final tripType = state.currentTripData?.type ?? TripType.INSTANT;
        bool _hasShownWarning = false;

        if (tripType == TripType.INSTANT) {
          _showFoundTripInstantBottomSheet(state);
        } else {
          // _buildTripDepositConfirmopup(state);
        }

        if (!_hasShownWarning &&
            timeWarning != null &&
            (DateTime.now().isAfter(timeWarning) ||
                DateTime.now().isAtSameMomentAs(timeWarning))) {
          _hasShownWarning = true; // ✅ Đánh dấu đã hiển thị
          AppDialog.show(
            context,
            timeWarning: const Duration(minutes: 15),
            title: 'Bạn đang trên đường đến điểm đón?',
            contentWidget: SingleLocationWidget(
              title: state.currentTripData?.pickupLocation.name ?? '',
              address: state.currentTripData?.pickupLocation.address ?? '',
            ),
            actions: [
              Row(
                spacing: AppSizes.width.w16,
                children: [
                  Expanded(
                    flex: 102,
                    child: CustomOutlinedButton(
                      text: 'Bỏ cuốc',
                      onPressed: () {
                        if (state.currentTripData?.id != null) {
                          _onSkipTripDeposit(state.currentTripData!.id);
                        }
                      },
                    ),
                  ),
                  Expanded(
                    flex: 208,
                    child: CustomButton(
                      text: 'Xác nhận đang đến',
                      onPressed: () => _bloc.add(
                          AcceptTripEvent.updateTripStatus(
                              TripStatus.coming, state.currentTripData!.id)),
                    ),
                  ),
                ],
              ),
            ],
          );
        }

      case TripStatus.coming:
        final tripType = state.currentTripData?.type ?? TripType.INSTANT;
        if (tripType == TripType.INSTANT) {
          _showComingTripBottomSheet(state);
        } else {
          showUpcomingRideDetailSheet(
            context: context,
            state: state,
            bloc: _bloc,
          );
        }
      case TripStatus.progress:
        _handleProgressTrip(state);
      case TripStatus.completed:
        // Không xử lý
        break;
      case TripStatus.canceled:
        _showCanceledTripDialog(state);
        break;
      case TripStatus.waiting:
        print('waiting');
        break;
      case TripStatus.looking:
        print('looking');
        break;
    }
  }

  void showUpcomingRideDetailSheet({
    required BuildContext context,
    required AcceptTripState state,
    required AcceptTripBloc bloc,
  }) {
    final difference =
        state.currentTripData!.timePickUp?.difference(DateTime.now());

    AppBottomSheet.showFullScreen(
      useRootNavigator: false,
      context,
      child: UpComingRideDetaiWidget(
        state: state,
        initialDuration: Duration(seconds: difference?.inSeconds ?? 0),
        onContactPressed: () => DialerUtils.openDialer(
          context: context,
          phoneNumber: state.currentTripData?.phoneCustomer ?? '0',
        ),
        onCancelPressed: () => bloc.add(AcceptTripEvent.cancelTrip()),
        onArrivedPressed: () => bloc.add(
          AcceptTripEvent.updateTripStatus(
            TripStatus.progress,
            state.currentTripData!.id,
          ),
        ),
      ),
    );
  }

  void _showFoundTripInstantBottomSheet(AcceptTripState state) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppBottomSheet.show(
        context,
        enableDrag: false,
        child: OnGoingPickupPopup(
          bloc: _bloc,
          locationTitle: state.currentTripData!.pickupLocation.name,
          locationAddress: state.currentTripData!.pickupLocation.address,
          onCancelTrip: () => _bloc.add(AcceptTripEvent.cancelTrip()),
          onComing: () => _bloc.add(AcceptTripEvent.updateTripStatus(
              TripStatus.coming, state.currentTripData!.id)),
          onSendMessageToCustomer: _buildSendMessageHandler(state),
        ),
      ).whenComplete(() {
        _currentShownTripId = null;
        _lastHandledTripStatus = null;
      });
    });
  }

  void _showComingTripBottomSheet(AcceptTripState state) {
    AppBottomSheet.show(
      context,
      child: WaitingPopup(
        locationTitle: state.currentTripData!.pickupLocation.name,
        locationAddress: state.currentTripData!.pickupLocation.address,
        onCancelTrip: () => _bloc.add(AcceptTripEvent.cancelTrip()),
        onProgress: () => _bloc.add(AcceptTripEvent.updateTripStatus(
            TripStatus.progress, state.currentTripData!.id)),
        customerPhoneNumber: state.currentTripData!.phoneCustomer,
      ),
    );
  }

  Future<void> _handleProgressTrip(AcceptTripState state) async {
    final isProgress = await context.router
        .push<bool>(RideOnGoingRoute(currentTripData: state.currentTripData!));
    if (isProgress == true) {
      context.router.pop();
    }
  }

  void _showCanceledTripDialog(AcceptTripState state) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppDialog.show(
        context,
        iconPath: AppSvgs.closeSquareSvg,
        barrierDismissible: false,
        title: 'Đã huỷ chuyến!',
        contentsText: [
          'Yêu cầu hủy chuyến đã được xử lý thành công. Bạn sẽ không nhận được điểm thưởng từ chuyến đi này.'
        ],
        actions: [
          CustomButton(
            text: 'Trở về trang chủ',
            onPressed: () {
              _bloc.add(AcceptTripEvent.resetState());
              context.router.pop();
            },
          )
        ],
      );
    });
  }

  VoidCallback _buildSendMessageHandler(AcceptTripState state) {
    return () {
      final roomId = state.room?.id;

      if (roomId == null || roomId.isEmpty) {
        return;
      }
      context.router.push(ChatDetailRoute(
        roomId: roomId,
      ));
    };
  }

  /// ✅ TỐI ƯU: Tách riêng popup handlers
  void _showNewTripPopUp(AcceptTripState state) {
    final data = state.tripInstantPopupData!;
    switch (data.type) {
      case AcceptTripPopupType.ADMIN_POPUP:
        _showAdminInstantPopup(state);
      case AcceptTripPopupType.DRIVER_POPUP:
      case AcceptTripPopupType.DRIVER_GROUP:
        _showDriverGroupInstantPopup(state);
    }
  }

  void _showAdminInstantPopup(AcceptTripState state) {
    playNotificationSound();

    AppBottomSheet.show(
      context,
      child: AdminRideNowPopup(
        pickupName: state.tripInstantPopupData?.pickupName ?? '---',
        pickupAddress: state.tripInstantPopupData?.pickupLocation ?? '---',
        dropoffAddress: '---',
        vehicleType:
            state.tripInstantPopupData?.vehicleType.title ?? Constants.kEmpty,
        phoneNumber:
            state.tripInstantPopupData?.phoneCustomer ?? Constants.kEmpty,
        onAcceptTrip: () {
          final tripId = state.tripInstantPopupData?.tripId;
          if (tripId == null || tripId.isEmpty) return;
          Navigator.of(context).pop();

          acceptTrip(tripId);
        },
        onSkipTrip: () {
          _bloc.add(AcceptTripEvent.skipTripInstant(
              state.tripInstantPopupData!.tripId));
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.router.pop();
          });
        },
      ),
    );
  }
//
  void _showDriverGroupInstantPopup(AcceptTripState state) {
    playNotificationSound();

    AppBottomSheet.show(
      context,
      child: DriverNewRideNowPopup(
        title: state.tripInstantPopupData?.pickupName ?? '---',
        address: state.tripInstantPopupData?.pickupLocation ?? '---',
        vehicleType: state.tripInstantPopupData?.vehicleType.title ?? '---',
        pointDeduction: '-${state.tripInstantPopupData?.point ?? 0}',
        onAcceptTrip: () {
          final tripId = state.tripInstantPopupData?.tripId;
          if (tripId == null) return;

          Navigator.of(context).pop();

          acceptTrip(tripId);
        },
        onSkipTrip: () {
          if (state.tripInstantPopupData != null &&
              state.tripInstantPopupData!.tripId.isNotEmpty) {
            _bloc.add(AcceptTripEvent.skipTripInstant(
                state.tripInstantPopupData!.tripId));
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.router.pop();
            });
          }
        },
      ),
    );
  }

  void acceptTrip(String tripId) {
    Future.delayed(const Duration(milliseconds: 300), () {
      _bloc.add(
        AcceptTripEvent.updateTripStatus(
          TripStatus.found,
          tripId,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: _buildAppBar(),
      body: BlocConsumer<AcceptTripBloc, AcceptTripState>(
        listenWhen: (previous, current) {
          if (!previous.shouldForceClosePopup && current.shouldForceClosePopup) {
            debugPrint('[LISTEN_WHEN] 🔴 shouldForceClosePopup=true - closing bottom sheet');
            _forceCloseAllBottomSheets();
            _bloc.add(const AcceptTripEvent.resetForceCloseFlag());
          }
          return true;
        },
        listener: (context, state) => _handleTripState(state),
        builder: _buildBody,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(200),
      child: BlocSelector<AcceptTripBloc, AcceptTripState, String?>(
        selector: (state) => state.province,
        builder: (context, province) {
          return CustomAppbar(
            titleWidget: _buildWalletWidget(),
            location: province,
            showNotification: true,
            hasUnread: true,
          );
        },
      ),
    );
  }

  Widget _buildWalletWidget() {
    return InkWell(
      onTap: () => context.router.push(RidePointRoute(showback: true)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWalletHeader(),
          SizedBox(height: AppSizes.height.h4),
          _buildWalletPoints(),
        ],
      ),
    );
  }

  Widget _buildWalletHeader() {
    return Row(
      children: [
        CustomIcon(
          path: AppSvgs.walletPrimarySvg,
          color: AppColor.white,
          size: AppSizes.square.r20,
        ),
        SizedBox(width: AppSizes.width.w8),
        CustomText('Ví điểm', style: AppStyle.heading15SemiBoldWhite),
      ],
    );
  }

  Widget _buildWalletPoints() {
    return BlocSelector<AcceptTripBloc, AcceptTripState, WalletEntity?>(
      selector: (state) => state.walletEntity,
      builder: (context, wallet) => CustomText(
        '${wallet?.point ?? 0} điểm',
        style: AppStyle.heading20BoldWhite,
      ),
    );
  }

  Widget _buildBody(BuildContext context, AcceptTripState state) {
    final isAirport = state.currentTripData?.type == TripType.AIRPORT;
    return Stack(
      children: [
        _buildMap(state),
        Positioned(
          bottom: AppSizes.width.w16,
          left: AppSizes.width.w16,
          right: AppSizes.width.w16,
          child: _buildBottomControls(state),
        ),
        if (state.currentTripData?.status == TripStatus.progress)
          _buildRideInProgress(state),
        if (state.currentTripData?.status == TripStatus.found &&
            state.currentTripData?.type != TripType.INSTANT)
          if (state.currentTripData?.status == TripStatus.found &&
              state.currentTripData?.type != TripType.INSTANT)
            _buildTripdepositConfirmPopup(state, isAirport),
      ],
    );
  }

  Widget _buildTripdepositConfirmPopup(AcceptTripState state, bool isAirport) {
    return InkWell(
      onTap: () => showUpcomingRideDetailSheet(
        context: context,
        state: state,
        bloc: _bloc,
      ),
      child: OverlayCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextRowSpaceWidget(
              leftText: 'Thời gian đón khách',
              leftTextStyle: AppStyle.heading15SemiBoldSecondary,
              rightText: DatetimeUtils.formatDateTime(
                  state.currentTripData?.timePickUp),
              rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
            ),
            if (!isAirport) ...[
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Thời gian thuê',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText:
                    '${DatetimeUtils.formatDate(state.currentTripData?.dateStart)} - ${DatetimeUtils.formatDate(state.currentTripData?.dateEnd)}',
                rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
              ),
            ],
            CustomDivider(height: AppSizes.height.h16),
            isAirport
                ? PickupDropoffWidget(
                    pickupName: state.currentTripData?.pickupLocation.name,
                    pickupAddress:
                        state.currentTripData?.pickupLocation.address,
                    dropoffAddress:
                        state.currentTripData?.dropoffLocation.address,
                    dropoffName: state.currentTripData?.dropoffLocation.name,
                  )
                : PickupDropoffWidget(
                    pickupAddress:
                        state.currentTripData?.pickupLocation.address,
                    dropoffAddress:
                        '${state.currentTripData?.dropoffLocation.name} - ${state.currentTripData?.dropoffLocation.province}',
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(AcceptTripState state) {
    return BlocSelector<AcceptTripBloc, AcceptTripState, Position?>(
      selector: (state) => state.currentPosition,
      builder: (context, pos) {
        return GoongMapWidget(
          markers: const [],
          location: LatLng(pos?.latitude ?? 0, pos?.longitude ?? 0.0),
        );
      },
    );
  }

  Widget _buildBottomControls(AcceptTripState state) {
    return !state.isEnableReceiveTrip
        ? _buildDisabledReceiveMode()
        : _buildEnabledReceiveMode(state);
  }

  Widget _buildDisabledReceiveMode() {
    return CustomCard(
      margin: EdgeInsets.zero,
      backgroundColor: AppColor.neutral900,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDisabledModeContent(),
          SizedBox(height: AppSizes.height.h16),
          _buildEnableButton(),
        ],
      ),
    );
  }

  void _buildTripDepositReminderPopup(AcceptTripState state) {
    final isAirport =
        state.tripDepositReminderPopupData?.type == TripType.AIRPORT.value;
    playNotificationSound();
    AppDialog.show(context,
        barrierDismissible: false,
        timeWarning: Duration(minutes: 15),
        title:
            isAirport ? 'Cuốc xe sân bay sắp tới' : 'Cuốc xe theo tour sắp tới',
        contentWidget: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextRowSpaceWidget(
              leftText: 'Thời gian đón khách',
              leftTextStyle: AppStyle.heading15SemiBoldSecondary,
              rightText: DatetimeUtils.formatDateTime(
                  state.tripDepositReminderPopupData?.timePickUp),
              rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
            ),
            if (!isAirport) ...[
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Thời gian thuê',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText:
                    '${DatetimeUtils.formatDate(state.tripDepositReminderPopupData?.dateStart)} - ${DatetimeUtils.formatDate(state.tripDepositReminderPopupData?.dateEnd)}',
                rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
              ),
            ],
            CustomDivider(height: AppSizes.height.h16),
            isAirport
                ? PickupDropoffWidget(
                    pickupName: state
                        .tripDepositReminderPopupData?.pickupLocationId?.name,
                    pickupAddress: state.tripDepositReminderPopupData
                        ?.pickupLocationId?.address,
                    dropoffAddress: state.tripDepositReminderPopupData
                        ?.dropoffLocationId?.address,
                    dropoffName: state
                        .tripDepositReminderPopupData?.dropoffLocationId?.name)
                : PickupDropoffWidget(
                    pickupAddress: state.tripDepositReminderPopupData
                        ?.pickupLocationId?.address,
                    dropoffAddress:
                        '${state.tripDepositReminderPopupData?.dropoffLocationId?.name} - ${state.tripDepositReminderPopupData?.dropoffLocationId?.province}',
                  )
          ],
        ),
        actions: [
          Row(
            spacing: AppSizes.width.w16,
            children: [
              Expanded(
                  child: CustomOutlinedButton(
                text: 'Bỏ cuốc',
                onPressed: () {
                  if (state.tripDepositReminderPopupData?.id != null) {
                    _onSkipTripDeposit(state.tripDepositReminderPopupData!.id!);
                  }
                },
              )),
              Expanded(
                  child: CustomButton(
                text: 'Xác nhận',
                onPressed: () {
                  final tripId = state.tripDepositReminderPopupData?.id;
                  if (tripId == null) return;
                  acceptTrip(tripId);
                },
              )),
            ],
          )
        ]);
  }

  void _buildTripDepositConfirmopup(AcceptTripState state) {
    final isAirport = state.currentTripData?.type == TripType.AIRPORT;
    AppDialog.show(context,
        barrierDismissible: false,
        contentWidget: InkWell(
          onTap: () {
            Navigator.of(context, rootNavigator: true).pop();
            showUpcomingRideDetailSheet(
              context: context,
              state: state,
              bloc: _bloc,
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextRowSpaceWidget(
                leftText: 'Thời gian đón khách',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: DatetimeUtils.formatDateTime(
                    state.currentTripData?.timePickUp),
                rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
              ),
              if (!isAirport) ...[
                SizedBox(height: AppSizes.height.h16),
                TextRowSpaceWidget(
                  leftText: 'Thời gian thuê',
                  leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                  rightText:
                      '${DatetimeUtils.formatDate(state.currentTripData?.dateStart)} - ${DatetimeUtils.formatDate(state.currentTripData?.dateEnd)}',
                  rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
                ),
              ],
              CustomDivider(height: AppSizes.height.h16),
              isAirport
                  ? PickupDropoffWidget(
                      pickupName: state.currentTripData?.pickupLocation.name,
                      pickupAddress:
                          state.currentTripData?.pickupLocation.address,
                      dropoffAddress:
                          state.currentTripData?.dropoffLocation.address,
                      dropoffName: state.currentTripData?.dropoffLocation.name)
                  : PickupDropoffWidget(
                      pickupAddress:
                          state.currentTripData?.pickupLocation.address,
                      dropoffAddress:
                          '${state.currentTripData?.dropoffLocation.name} - ${state.currentTripData?.dropoffLocation.province}',
                    )
            ],
          ),
        ));
  }

  void _onSkipTripDeposit(String tripId) {
    _bloc.add(AcceptTripEvent.skipTripDeposit(tripId));
  }

  Widget _buildDisabledModeContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomIcon(path: AppSvgs.redDot, size: AppSizes.square.r16),
        SizedBox(width: AppSizes.width.w16),
        RichText(
          text: TextSpan(
            style: AppStyle.body18RegularWhite,
            children: [
              TextSpan(text: 'Bạn đang'),
              TextSpan(
                text: ' TẮT ',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              TextSpan(text: 'chế độ nhận cuốc'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEnableButton() {
    return CustomButton(
      text: 'Bật nhận cuốc',
      backgroundColor: AppColor.surfaceWhite,
      foregroundColor: AppColor.textPrimary,
      icon: AppSvgs.powerIc,
      onPressed: _buildEnableTripHandler(),
    );
  }

  VoidCallback _buildEnableTripHandler() {
    return () async {
      final userInfo = await _bloc.getAccountProfileUsecase();
      if (userInfo.status != AccountStatus.ACTIVE) {
        _showRenewActivityDialog();
      } else {
        _bloc.add(const AcceptTripEvent.enableReceiveTrip());
      }
    };
  }

  void _showRenewActivityDialog() {
    AppDialog.show(
      context,
      title: 'Chưa gia hạn hoạt động!',
      iconPath: AppSvgs.warningIc,
      contentsText: [
        'Bạn chưa gia hạn hoạt động để RideNow chia cuốc xe cho bạn.',
        'Vui lòng gia hạn hoạt động ngay để nhận cuốc, kiếm thu nhập hấp dẫn!',
      ],
      contentTextAlign: TextAlign.center,
      actionsBuilder: (_) => [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w24),
          child: CustomButton(
            text: 'Gia hạn hoạt động',
            onPressed: () {
              context.router.pop(); // Đóng dialog trước
              context.router.push(RenewDriverActivityRoute());
            },
          ),
        ),
        SizedBox(height: AppSizes.height.h16),
      ],
    );
  }

  Widget _buildEnabledReceiveMode(AcceptTripState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomCircleButton(
          onPressed: () => _bloc.add(const AcceptTripEvent.enableReceiveTrip()),
        ),
      ],
    );
  }

  Widget _buildRideInProgress(AcceptTripState state) {
    return OverlayCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.height.h16,
        children: [
          CustomIcon(
            path: AppSvgs.mdiCarConnectedIcSvg,
            color: AppColor.primary,
            size: AppSizes.square.r48,
          ),
          CustomText(
            'Cuốc Xe đang được thực hiện',
            style: AppStyle.heading20BoldTextPrimary,
          ),
          PickupDropoffWidget(
            pickupName: state.currentTripData?.pickupLocation.name,
            pickupAddress: state.currentTripData?.pickupLocation.address,
            dropoffName: state.currentTripData?.dropoffLocation.name,
            dropoffAddress: state.currentTripData?.dropoffLocation.address,
          ),
          CustomButton(
            text: 'Xác nhận hoàn thành đơn',
            onPressed: () {
              final tripId = state.currentTripData?.id;
              if (tripId != null) {
                _bloc.add(AcceptTripEvent.updateTripStatus(
                  TripStatus.completed,
                  tripId,
                ));
              }
            },
          ),
        ],
      ),
    );
  }
}
