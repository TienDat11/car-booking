// Flutter imports:
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/enums/trip_history_status.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/activity-history/bloc/activity_history_bloc.dart';
import 'package:carbooking/features/common/activity-history/widgets/activity_history_item_widget.dart';
import 'package:carbooking/features/common/activity-history/widgets/scheduled_ride_item_widget.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/card/custom_primary_light_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:flutter_svg/svg.dart';

@RoutePage()
class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key, required this.showBack});

  final bool? showBack;

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  late final ActivityHistoryBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<ActivityHistoryBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const ActivityHistoryEvent.initial());
    });
    super.initState();
  }

  @override
  dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        showBack: widget.showBack ?? false,
        title: 'Lịch sử hoạt động',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
      ),
      body: BlocBuilder<ActivityHistoryBloc, ActivityHistoryState>(
        builder: (context, state) {
          final tripHistories = state.bookingHistory;
          final scheduleRides = state.scheduleRides;

          if (tripHistories.isEmpty && scheduleRides.isEmpty) {
            return RefreshIndicator(
              onRefresh: () async {
                _bloc.add(const ActivityHistoryEvent.initial());
              },
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize
                              .min,
                          children: [
                            SvgPicture.asset(AppSvgs.emptySvg),
                            SizedBox(height: AppSizes.height.h16),
                            CustomText(
                              'Chưa có lịch sử hoạt động',
                              style: AppStyle.body15RegularTextPrimary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              _bloc.add(const ActivityHistoryEvent.initial());
            },
            child: ListView(
              padding: EdgeInsets.all(AppSizes.width.w16),
              children: [
                if (context.isDriver) ...[
                  _buildScheduledRidesList(),
                  SizedBox(height: AppSizes.height.h24),
                ],
                _buildActivityHistoryList(tripHistories),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildScheduledRidesList() {
    return BlocSelector<ActivityHistoryBloc, ActivityHistoryState,
        _ActivityHistoryView>(
      selector: (state) => _ActivityHistoryView(
        items: state.scheduleRides,
        hasMore: state.hasMoreScheduled,
        isLoading: state.isLoadingScheduled,
      ),
      builder: (context, view) {
        return CustomPrimaryLightCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(
                'Cuốc xe đặt trước',
                style: AppStyle.heading20BoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              if (view.items.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomText('Bạn chưa có cuốc xe đặt trước nào!'),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: view.items.length,
                  separatorBuilder: (_, __) => CustomDivider(
                    height: AppSizes.height.h32,
                    color: AppColor.primary,
                  ),
                  itemBuilder: (context, index) {
                    final scheduleRide = view.items[index];
                    return ScheduledRideItemWidget(
                      onTap: () => onTapDetail(scheduleRide.tripId.id),
                      title: _buildTripTitle(scheduleRide),
                      dateTime: scheduleRide.tripId.dateStart,
                    );
                  },
                ),
              if (view.hasMore) ...[
                SizedBox(height: AppSizes.height.h16),
                CustomButton.small(
                  text: view.isLoading ? 'Đang tải...' : 'Xem thêm',
                  height: AppSizes.height.h48,
                  backgroundColor: AppColor.neutral900,
                  isExpanded: false,
                  onPressed: view.isLoading
                      ? null
                      : () {
                          context.read<ActivityHistoryBloc>().add(
                                const ActivityHistoryEvent.loadMoreScheduled(),
                              );
                        },
                ),
              ]
            ],
          ),
        );
      },
    );
  }

  Widget _buildActivityHistoryList(
      List<BookingActivityHistoryEntity> tripHistories) {
    return BlocSelector<ActivityHistoryBloc, ActivityHistoryState,
        _ActivityHistoryView>(
      selector: (state) => _ActivityHistoryView(
        items: state.bookingHistory,
        hasMore: state.hasMoreHistory,
        isLoading: state.isLoading,
      ),
      builder: (context, view) {
        return CustomCard(
          margin: EdgeInsets.all(0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (view.items.isNotEmpty) ...[
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: view.items.length,
                  separatorBuilder: (_, __) =>
                      CustomDivider(height: AppSizes.height.h32),
                  itemBuilder: (context, index) {
                    final tripHistory = view.items[index];

                    return ActivityHistoryItemWidget(
                      onTap: () => onTapDetail(tripHistory.tripId.id),
                      title: _buildTripTitle(tripHistory),
                      time: tripHistory.tripId.dateStart,
                      status: TripStatus.fromValue(
                          tripHistory.tripId.status.trim()),
                      points: tripHistory.point > 0
                          ? tripHistory.point.toString()
                          : null,
                      walletTransaction: tripHistory.type,
                    );
                  },
                ),
                CustomDivider(height: AppSizes.height.h32),
                if (view.hasMore)
                  CustomButton.small(
                    text: view.isLoading ? 'Đang tải...' : 'Xem thêm',
                    height: AppSizes.height.h48,
                    backgroundColor: AppColor.neutral900,
                    isExpanded: false,
                    onPressed: view.isLoading
                        ? null
                        : () {
                            _bloc.add(
                                const ActivityHistoryEvent.loadMoreHistory());
                          },
                  ),
              ] else
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CustomText('Bạn chưa có cuốc xe nào!'),
                ),
            ],
          ),
        );
      },
    );
  }

  String _buildTripTitle(BookingActivityHistoryEntity trip) {
    final type = trip.type;
    final tripType = TripType.fromValue(trip.tripId.type);
    final pickup = trip.tripId.pickupLocationId.address.firstPart;
    final dropoffLocation = trip.tripId.dropoffLocationId;

    if (tripType == TripType.TOUR) {
      final dropoffText =
          '${dropoffLocation.name} - ${dropoffLocation.province}';
      return '${type.title}: $pickup → $dropoffText';
    }

    final dropoff = dropoffLocation.address.firstPart;
    if (pickup.isNotEmpty && dropoff.isNotEmpty) {
      return '${type.title}: $pickup → $dropoff';
    }

    return type.title;
  }

  void onTapDetail(String tripid) {
    context.router.push(
      ActivityTripDetailRoute(tripId: tripid),
    );
  }
}

class _ActivityHistoryView {
  final List<BookingActivityHistoryEntity> items;
  final bool hasMore;
  final bool isLoading;

  _ActivityHistoryView({
    required this.items,
    required this.hasMore,
    required this.isLoading,
  });
}
