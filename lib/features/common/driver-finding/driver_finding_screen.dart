// Flutter imports:
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottom-sheet/app_bottom_sheet.dart';
import 'package:carbooking/core/widgets/button/custom_back_button.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/custom_user_info.dart';
import 'package:carbooking/core/widgets/common/custom_wallet_widget.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/entities/geo/address_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';

import 'package:carbooking/domain/enums/booking_status.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/features/common/driver-finding/widgets/driver_found_widget.dart';
import 'package:carbooking/features/common/driver-finding/widgets/driver_waiting_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/driver-finding/bloc/driver_finding_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/bottom-sheet/custom_bottom_sheet.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/map/custom_map.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/utils/notification_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:map4d_map/map4d_map.dart';

@RoutePage()
class DriverFindingScreen extends StatefulWidget {
  final String tripId;

  const DriverFindingScreen({super.key, required this.tripId});

  @override
  State<DriverFindingScreen> createState() => _DriverFindingScreenState();
}

class _DriverFindingScreenState extends State<DriverFindingScreen> {
  late DriverFindingBloc _bloc;
  MFMapViewController? _mapController;
  @override
  void initState() {
    super.initState();
    _bloc = di.get<DriverFindingBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(DriverFindingEvent.initial(widget.tripId));
    });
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
      body: BlocListener<DriverFindingBloc, DriverFindingState>(
        listener: (context, state) {
          switch (state.tripStatus) {
            case TripStatus.found:
            case TripStatus.coming:
            case TripStatus.progress:
              AppBottomSheet.showFullScreen(context,
                  child: DriverFoundWidget(
                    state: state,
                    bloc: _bloc,
                  ));
              break;
            case TripStatus.canceled:
              context.router.pop();
              AppDialog.show(context,
                  iconPath: AppSvgs.closeSquareSvg,
                  barrierDismissible: false,
                  title: 'Đã huỷ chuyến!',
                  contentsText: [
                    'Yêu cầu hủy chuyến đã được xử lý thành công. Bạn sẽ không nhận được điểm thưởng từ chuyến đi này.',
                  ],
                  actions: [
                    CustomButton(
                      text: 'Trở về trang chủ',
                      onPressed: () => context.router.popUntilRoot(),
                    )
                  ]);
              break;
            case TripStatus.completed:
              context.router.replace(
                ActivityTripDetailRoute(tripId: state.currentTrip?.id ?? ''),
              );
              break;
            case TripStatus.waiting:
              context.router.pop();
              AppDialog.show(context,
                  iconPath: AppSvgs.closeSquareSvg,
                  barrierDismissible: false,
                  title: 'Đã huỷ chuyến!',
                  contentsText: [
                    'Chuyến đi đã bị hủy bởi tài xế, hệ thống dang tìm tài xế mới!.',
                  ],
                  actions: [
                    CustomButton(
                      text: 'OK',
                      onPressed: () {
                        AppBottomSheet.show(context,
                            enableDrag: false,
                            barrierColor: Colors.transparent,
                            child: DriverWaitingWidget(
                              bloc: _bloc,
                              state: state,
                            ));
                      },
                    )
                  ]);

            default:
              AppBottomSheet.show(context,
                  enableDrag: false,
                  barrierColor: Colors.transparent,
                  child: DriverWaitingWidget(
                    bloc: _bloc,
                    state: state,
                  ));
          }
          //
        },
        child: BlocSelector<DriverFindingBloc, DriverFindingState,
            TripDetailEntity?>(
          selector: (state) => state.tripDetail,
          builder: (context, tripDetail) {
            if (tripDetail == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final pickup = tripDetail.pickupLocation.coordinates;
            final dropoff = tripDetail.dropoffLocation.coordinates;

            final pickupLatLng = MFLatLng(pickup?.lat ?? 0, pickup?.lng ?? 0);
            final dropoffLatLng =
                MFLatLng(dropoff?.lat ?? 0, dropoff?.lng ?? 0);

            // ✅ Khi đã có dữ liệu thì cập nhật vị trí camera
            SchedulerBinding.instance.addPostFrameCallback((_) {
              if (_mapController != null) {
                final adjustedLat =
                    pickupLatLng.latitude - 0.0009; // lệch xuống
                final adjustedLng = pickupLatLng.longitude;

                _mapController!.moveCamera(
                  MFCameraUpdate.newLatLng(
                    MFLatLng(adjustedLat, adjustedLng),
                  ),
                );
              }
            });

            return Stack(
              children: [
                Map4dCustom(
                  initialCameraPosition: MFCameraPosition(
                    target: pickupLatLng,
                    zoom: 18.0,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                  },
                  markers: {
                    MFMarker(
                      markerId: const MFMarkerId('pickup'),
                      position: pickupLatLng,
                      infoWindow: const MFInfoWindow(title: 'Điểm đón'),
                    ),
                    MFMarker(
                      markerId: const MFMarkerId('dropoff'),
                      position: dropoffLatLng,
                      infoWindow: const MFInfoWindow(title: 'Điểm đến'),
                    ),
                  },
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 12,
                  left: 12,
                  child: const CustomBackButton(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
