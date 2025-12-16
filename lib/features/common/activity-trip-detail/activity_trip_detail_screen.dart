// Flutter imports: (giữ nguyên)
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/dialer_utils.dart';
import 'package:carbooking/core/utils/global_socket_utils.dart';
import 'package:carbooking/core/utils/point_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/widgets/common/custom_single_location.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/features/common/activity-trip-detail/bloc/activity_trip_detail_bloc.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/custom_user_info.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

@RoutePage()
class ActivityTripDetailScreen extends StatefulWidget {
  const ActivityTripDetailScreen({super.key, this.tripId});
  final String? tripId;

  @override
  State<ActivityTripDetailScreen> createState() =>
      _ActivityTripDetailScreenState();
}

class _ActivityTripDetailScreenState extends State<ActivityTripDetailScreen> {
  late ActivityTripDetailBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<ActivityTripDetailBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (widget.tripId != null) {
        _bloc.add(ActivityTripDetailEvent.initial(widget.tripId!));
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Thông tin chuyến đi'),
      body: BlocBuilder<ActivityTripDetailBloc, ActivityTripDetailState>(
        builder: (context, state) => _buildBody(state),
      ),
      bottomNavigationBar:
          BlocBuilder<ActivityTripDetailBloc, ActivityTripDetailState>(
        builder: (context, state) => _buildBottomBar(state),
      ),
    );
  }

  Widget _buildBody(ActivityTripDetailState state) {
    final trip = state.tripDetail;
    final currentUserId = state.currentUserId;
    final isPartner = trip?.userPartnerData.userId == currentUserId;
    final isDriver = trip?.userDriverData.userId == currentUserId;
    final status = TripStatus.fromValue(trip?.status);
    final tripType = TripType.fromValue(trip?.type);

    // ✅ Ưu tiên hiển thị chuyến đã hủy trước
    if (status == TripStatus.canceled &&
        (tripType == TripType.AIRPORT || tripType == TripType.TOUR)) {
      return _buildCanceledAirportTourView(trip, tripType, status);
    }

    // 🧭 Driver - Chuyến chưa hoàn thành/hủy
    if (isDriver &&
        status != TripStatus.canceled &&
        status != TripStatus.completed) {
      return _buildDriverView(trip, tripType);
    }

    // 🧭 Partner - Airport/Tour
    if (isPartner &&
        (tripType == TripType.AIRPORT || tripType == TripType.TOUR)) {
      return _buildPartnerAirportTourView(state, trip, tripType, status);
    }

    // 🧭 Mặc định
    return _buildDefaultView(trip, currentUserId, isPartner, status);
  }

  // DRIVER VIEW - Tách riêng, giữ nguyên 100%
  ListView _buildDriverView(TripDetailEntity? trip, TripType tripType) {
    return ListView(
      padding: AppPadding.viewPaddingHori16Veti24,
      children: [
        _buildStatusRow(
            'Trạng thái thực hiện', TripStatus.fromValue(trip?.status)),
        _space16,
        _buildTextRow(
            'Hình thức chuyến xe', TripType.fromValue(trip?.type).title),
        _space16,
        _buildTextRow(
            'Loại xe', VehicleType.fromValue(trip?.vehicleType).title),
        CustomDivider(),
        _buildTextRow('Thời gian đón khách',
            DatetimeUtils.formatDateTime(trip?.timePickUp ?? DateTime.now())),
        _space16,
        if (tripType == TripType.TOUR) ...[
          _buildTextRow('Số ngày thuê', '${trip?.duration} ngày'),
          _space16,
          _buildTextRow('Thời gian thuê',
              '${DatetimeUtils.formatDate(trip?.dateStart)} - ${DatetimeUtils.formatDate(trip?.dateEnd)}'),
          _space16,
        ],
        _buildTextRow('Số điện thoại khách đi', trip?.phoneCustomer ?? ''),
        _space16,
        Align(
          alignment: Alignment.centerRight,
          child: SizedBox(
              width: 250,
              child: CustomText(
                'Số điện thoại của khách đi sẽ được hiển thị 2 giờ trước thời gian hẹn.',
                style: AppStyle.body14RegularItalicSecondary,
                textAlign: TextAlign.end,
              )),
        ),
        _space16,
        PickupDropoffWidget(
          pickupAddress: trip?.pickupLocation.address ?? '',
          dropoffAddress: tripType == TripType.TOUR
              ? '${trip?.dropoffLocation.name} - ${trip?.dropoffLocation.province}'
              : trip?.dropoffLocation.address,
        ),
        _space16,
        _buildTextRow('Giá thu khách',
            PointUtils.formatMoneyFromInt(trip?.customerPrice ?? 0),
            style: AppStyle.heading15SemiBoldTextPrimary),
        _space16,
        _buildTextRow('Điểm khấu trừ', '-${trip?.point ?? 0} điểm',
            style: AppStyle.heading18SemiBoldTextPrimary),
        _space16,
        _buildWalletRow(),
        _space16,
        _buildTextRow('Mã đơn hàng', trip?.code ?? 'null'),
        CustomText(
          'Điểm khấu trừ sẽ được chuyển qua Ví điểm của Người đặt cuốc khi bạn xác nhận hoàn thành chuyến đi.',
          style: AppStyle.body14RegularItalicSecondary,
        ),
      ],
    );
  }

  ListView _buildCanceledAirportTourView(
      TripDetailEntity? trip, TripType tripType, TripStatus status) {
    return ListView(
      padding: AppPadding.viewPaddingHori16Veti24,
      children: [
        _buildTextRow('Mã đơn hàng', trip?.code ?? '—'),
        _space16,
        _buildTextRow('Hình thức chuyến xe', tripType.title),
        _space16,
        _buildTextRow(
            'Loại xe', VehicleType.fromValue(trip?.vehicleType).title),
        _space16,
        _buildWalletRow(),
        _space16,
        _buildStatusRow('Trạng thái thực hiện', status),
        CustomDivider(),
        PickupDropoffWidget(
          pickupAddress: trip?.pickupLocation.address ?? '',
          dropoffAddress: tripType == TripType.TOUR
              ? '${trip?.dropoffLocation.name} - ${trip?.dropoffLocation.province}'
              : trip?.dropoffLocation.address,
        ),
        _space16,
      ],
    );
  }

  // ✅ PARTNER AIRPORT/TOUR VIEW - Tách riêng, giữ nguyên 100%
  ListView _buildPartnerAirportTourView(ActivityTripDetailState state,
      TripDetailEntity? trip, TripType tripType, TripStatus status) {
    return ListView(
      padding: AppPadding.viewPaddingHori16Veti24,
      children: [
        if (status != TripStatus.looking &&
            status != TripStatus.waiting &&
            trip?.userDriverData != null) ...[
          DriverInfo(
            name: trip?.userDriverData.fullName ?? '',
            role: 'Tài xế',
            plateNumber: trip?.userDriverData.licensePlate ?? '',
            carInfo: trip?.userDriverData.vehicleBrand ?? '',
          ),
          _space16,
        ],
        _buildTextRow(
            'Hình thức chuyến xe', TripType.fromValue(trip?.type).title),
        _space16,
        _buildTextRow(
            'Loại xe', VehicleType.fromValue(trip?.vehicleType).title),
        _space16,
        if (tripType == TripType.TOUR) ...[
          _buildTextRow('Số ngày thuê', '${trip?.duration} ngày'),
          _space16,
          _buildTextRow('Thời gian thuê',
              '${DatetimeUtils.formatDate(trip?.dateStart)} - ${DatetimeUtils.formatDate(trip?.dateEnd)}'),
          _space16,
        ],
        _buildTextRow('Thời gian đón khách',
            DatetimeUtils.formatDateTime(trip?.timePickUp ?? DateTime.now())),
        _space16,
        _buildTextRow('Số điện thoại khách đi', trip?.phoneCustomer ?? ''),
        _space16,
        if (status == TripStatus.completed)
          PickupDropoffWidget(
            pickupAddress: trip?.pickupLocation.address ?? '',
            dropoffAddress: tripType == TripType.TOUR
                ? '${trip?.dropoffLocation.name ?? ''} - ${trip?.dropoffLocation.province ?? ''}'
                : trip?.dropoffLocation.address ?? '',
          )
        else if (tripType == TripType.TOUR)
          CustomSingleLocation(
            title: 'Điểm đón',
            address: trip?.pickupLocation.address ?? '',
          )
        else if (tripType == TripType.AIRPORT)
          PickupDropoffWidget(
            pickupAddress: trip?.pickupLocation.address ?? '',
            dropoffName: trip?.dropoffLocation.name,
            dropoffAddress: trip?.dropoffLocation.address,
          ),
        CustomDivider(),
        _buildTextRow('Giá thu khách',
            PointUtils.formatMoneyFromInt(trip?.customerPrice ?? 0),
            style: AppStyle.heading15SemiBoldTextPrimary),
        CustomDivider(),
        _buildTextRow('Điểm thưởng', '+${trip?.point ?? 0} điểm',
            style: AppStyle.heading18SemiBoldPrimary),
        _space16,
        _buildWalletRow(),
        _space16,
        _buildTextRow('Mã đơn hàng', trip?.code ?? 'null'),
        _space16,
        _buildStatusRow('Trạng thái thực hiện', status),
        _space16,
        CustomText(
          'Điểm khấu trừ sẽ được chuyển qua Ví điểm của Người đặt cuốc khi bạn xác nhận hoàn thành chuyến đi.',
          style: AppStyle.body14RegularItalicSecondary,
        ),
      ],
    );
  }

  // ✅ DEFAULT VIEW - Tách riêng, giữ nguyên 100%
  ListView _buildDefaultView(TripDetailEntity? trip, String currentUserId,
      bool isPartner, TripStatus status) {
    return ListView(
      padding: AppPadding.viewPaddingHori16Veti24,
      children: [
        _buildTextRow('Mã đơn hàng', trip?.code ?? 'null'),
        _space16,
        _buildStatusRow('Trạng thái thực hiện', status),
        _space16,
        if (status != TripStatus.canceled) ...[
          _buildTextRow(
            isPartner ? 'Điểm thưởng' : 'Điểm khấu trừ',
            '${isPartner ? '+' : '-'}${trip?.point ?? 0} điểm',
            style: isPartner
                ? AppStyle.heading18SemiBoldPrimary
                : AppStyle.heading18SemiBoldTextPrimary,
          ),
          _space16,
        ],
        _buildWalletRow(),
        CustomDivider(),
        if (status != TripStatus.canceled && status != TripStatus.waiting) ...[
          _buildTextRow('Số điện thoại khách đi', trip?.phoneCustomer ?? ''),
          _space16,
          if (!isPartner) ...[
            _buildTextRow(
                'Thời gian đón khách',
                DatetimeUtils.formatDateTime(
                    trip?.timePickUp ?? DateTime.now())),
            _space16,
            _buildTextRow(
                'Thời gian cập nhật',
                DatetimeUtils.formatDateTime(
                    trip?.updatedAt ?? DateTime.now())),
            _space16,
          ] else ...[
            DriverInfo(
              name: trip?.userDriverData.fullName ?? '',
              role: 'Tài xế',
              plateNumber: trip?.userDriverData.licensePlate ?? '',
              carInfo: trip?.userDriverData.vehicleBrand ?? '',
            ),
            _space16,
          ],
        ],
        PickupDropoffWidget(
          pickupAddress: trip?.pickupLocation.address ?? '',
          dropoffAddress: trip?.type == TripType.TOUR.value
              ? '${trip?.dropoffLocation.name} - ${trip?.dropoffLocation.province}'
              : trip?.dropoffLocation.address,
        ),
      ],
    );
  }

  // ✅ BOTTOM BAR - Tách riêng, giữ nguyên 100% logic
  Widget _buildBottomBar(ActivityTripDetailState state) {
    final trip = state.tripDetail;
    final currentUserId = state.currentUserId;
    final roomId = trip?.chatId;
    final partnerName = trip?.userPartnerData.fullName;
    final driverName = trip?.userDriverData.fullName;
    final isDriver = trip?.userDriverData.userId == currentUserId;
    final isPartner = trip?.userPartnerData.userId == currentUserId;
    final status = TripStatus.fromValue(trip?.status);
    final isCompleted = status == TripStatus.completed;
    final isCanceled = status == TripStatus.canceled;

    if (isDriver && !isCompleted && !isCanceled) {
      return CustomBottomBar(
          child:
              _buildDriverBottomBar(roomId, partnerName, currentUserId, state));
    }
    if (isPartner && !isCompleted && !isCanceled) {
      return CustomBottomBar(
          child: _buildPartnerBottomBar(
              state, trip, roomId, driverName, status, currentUserId));
    }
    return CustomBottomBar(
      child: CustomOutlinedButton(
        text: 'Liên hệ Admin',
        backgroundColor: AppColor.white,
        icon: AppSvgs.callIcSvg,
        onPressed: () {},
      ),
    );
  }

  Widget _buildDriverBottomBar(String? roomId, String? partnerName,
      String currentUserId, ActivityTripDetailState state) {
    return Column(children: [
      CustomOutlinedButton(
        text: 'Liên hệ Khách đi',
        icon: AppSvgs.callIcSvg,
        backgroundColor: AppColor.black,
        foregroundColor: AppColor.white,
        // onPressed: () => DialerUtils.openDialer(
        //   // ← DÙNG UTIL!
        //   context: context,
        //   phoneNumber: state.tripDetail?.phoneCustomer ?? '',
        // ),
      ),
      _space10,
      Row(children: [
        Expanded(
            flex: 7,
            child: CustomOutlinedButton(
              foregroundColor: AppColor.accentAlert,
              text: 'Huỷ cuốc',
              onPressed: () => _bloc.add(ActivityTripDetailEvent.cancelTrip()),
            )),
        _space8,
        Expanded(
            flex: 13,
            child: CustomOutlinedButton(
              text: 'Nhắn cho người đặt',
              icon: AppSvgs.chatSvg,
              backgroundColor: AppColor.black,
              foregroundColor: AppColor.white,
              onPressed: () {
                _navigateToChat(roomId, partnerName, currentUserId);
              },
            )),
      ]),
    ]);
  }

  Widget _buildPartnerBottomBar(
      ActivityTripDetailState state,
      TripDetailEntity? trip,
      String? roomId,
      String? driverName,
      TripStatus status,
      String currentUserId) {
    if (status == TripStatus.looking || status == TripStatus.waiting) {
      return Row(children: [
        Expanded(
            flex: 4,
            child: CustomOutlinedButton(
              foregroundColor: AppColor.accentAlert,
              text: 'Huỷ chuyến',
              onPressed: () => trip?.id != null
                  ? _bloc.add(ActivityTripDetailEvent.cancelTrip())
                  : null,
            )),
        SizedBox(width: 12),
        Expanded(
            flex: 6,
            child: CustomOutlinedButton(
              text: 'Liên hệ Admin',
              icon: AppSvgs.callIcSvg,
              backgroundColor: AppColor.white,
              onPressed: () {},
            )),
      ]);
    }
    return Row(children: [
      Expanded(
          flex: 4,
          child: CustomOutlinedButton(
            foregroundColor: AppColor.accentAlert,
            text: 'Huỷ chuyến',
            onPressed: () => trip?.id != null
                ? _bloc.add(ActivityTripDetailEvent.cancelTrip())
                : null,
          )),
      SizedBox(width: 12),
      Expanded(
          flex: 6,
          child: CustomOutlinedButton(
            text: 'Nhắn tài xế',
            icon: AppSvgs.chatSvg,
            backgroundColor: AppColor.black,
            foregroundColor: AppColor.white,
            onPressed: () {
              _navigateToChat(roomId, driverName, currentUserId);
            },
          )),
    ]);
  }

  Future<void> _navigateToChat(
    String? roomId,
    String? chatName,
    String currentUserId,
  ) async {
    final trip = _bloc.state.tripDetail;
    final tripId = trip?.id;
    final driverId = trip?.userDriverData.userId;
    final partnerId = trip?.userPartnerData.userId;
    final chatId = trip?.chatId;

    print('[CHAT] $chatId');
    if (chatName == null || chatName.isEmpty) {
      ToastUtils.showError('Thiếu tên người chat');
      return;
    }

    if (chatId != null && chatId.isNotEmpty) {
      context.router.push(ChatDetailRoute(roomId: chatId));
      return;
    }

    if (driverId == null || partnerId == null || tripId == null) {
      ToastUtils.showError('Thiếu thông tin người dùng để tạo phòng chat');
      return;
    }

    _bloc.add(ActivityTripDetailEvent.createRoom(
        userIds: [driverId, partnerId], tripId: tripId));
  }

  // HELPER METHODS - Giữ nguyên logic, chỉ tối ưu syntax
  Widget get _space16 => SizedBox(height: AppSizes.height.h16);
  Widget get _space10 => SizedBox(height: AppSizes.height.h10);
  Widget get _space8 => SizedBox(width: AppSizes.width.w8);

  Widget _buildTextRow(String left, String right, {TextStyle? style}) =>
      TextRowSpaceWidget(
        leftText: left,
        rightText: right,
        rightTextStyle: style ?? AppStyle.body15RegularTextPrimary,
      );

  Widget _buildStatusRow(String left, TripStatus status) => TextRowSpaceWidget(
        leftText: left,
        rightWidget: StatusWidget(statusType: status),
      );

  Widget _buildWalletRow() => TextRowSpaceWidget(
        leftText: 'Hình thức',
        rightWidget: Row(children: [
          CustomIcon(path: AppSvgs.walletPrimarySvg, size: AppSizes.square.r24),
          _space8,
          CustomText('Ví điểm', style: AppStyle.body15RegularTextPrimary),
        ]),
      );
}
