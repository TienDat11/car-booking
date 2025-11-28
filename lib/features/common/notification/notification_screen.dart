// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/model/notification-model/notification_model.dart';
import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:carbooking/domain/enums/notification_icon_type.dart';
import 'package:carbooking/domain/enums/notification_type.dart';
import 'package:carbooking/features/common/notification/bloc/notification_bloc.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/features/common/notification/widgets/notification_item_widget.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/empty_widget.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

@RoutePage()
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late NotificationBloc _bloc;

  @override
  void initState() {
    _bloc = di.get();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const NotificationEvent.initial());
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
    // return BaseView.bloc(
    //     bloc: _bloc,
    //     appBar: CustomSmallAppbar(title: 'Thông báo'),
    //     body: BlocBuilder<NotificationBloc, NotificationState>(
    //       builder: (context, state) {
    //         final notifi = state.notifications;
    //         return ListView.builder(
    //             padding: EdgeInsets.symmetric(vertical: AppSizes.height.h24),
    //             itemCount: notifi.length,
    //             itemBuilder: (context, index) {
    //               return NotificationItemWidget(
    //                 onTap: () {
    //                   context.router.push(AvailableDepositTripRoute());
    //                   // _handleNotificationTap(context, notifi[index]);
    //                 },
    //                 isRead: notifi[index].isRead,
    //                 icon: notifi[index].iconType.icon,
    //                 title: notifi[index].title,
    //                 subTitle: notifi[index].context,
    //               );
    //             });
    //       },
    //     ));
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Thông báo'),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          final displayList =
              List<NotificationEntity>.from(state.notifications);

          // Nếu là driver, thêm thông báo bắt buộc nếu chưa có
          if (context.isDriver) {
            if (!displayList
                .any((n) => n.iconType == NotificationIconType.document)) {
              displayList.insert(
                0,
                NotificationEntity(
                  id: 'local_doc_1',
                  title: 'Cuốc xe đặt trước có thể nhận',
                  context:
                      'Hệ thống đang có các cuốc xe đặt trước bạn có thể nhận. Bấm vào đây để xem danh sách đầy đủ.',
                  isRead: true,
                  iconType: NotificationIconType.document,
                  type: NotificationType.listDeposit,
                  userAccept: '',
                  isHidden: false,
                  notificationAt: DateTime.now(),
                ),
              );
            }
          }

          // Nếu danh sách trống, hiển thị widget rỗng
          if (displayList.isEmpty) {
            return const EmptyWidget(message: 'Không có thông báo');
          }

          // Hiển thị list thông báo
          return ListView.builder(
            padding: EdgeInsets.symmetric(vertical: AppSizes.height.h24),
            itemCount: displayList.length,
            itemBuilder: (context, index) {
              final item = displayList[index];
              return Container(
                color: item.iconType == NotificationIconType.document
                    ? AppColor.primaryLight
                    : AppColor.primaryLight,
                child: NotificationItemWidget(
                  onTap: () => _handleNotificationTap(context, item),
                  isRead: item.isRead,
                  icon: item.iconType.icon,
                  title: item.title,
                  subTitle: item.context,
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _handleNotificationTap(
      BuildContext context, NotificationEntity notifi) async {
    final router = context.router;
    final notiIconType = notifi.iconType;
    print('[Notifi] $notifi');
    await Future.microtask(() async {
      switch (notiIconType) {
        case NotificationIconType.walletBlue:
        case NotificationIconType.autoRenewSuccess:
        case NotificationIconType.walletTrue:
        case NotificationIconType.walletFalse:
          final id = notifi.walletHistoryId;
          if (id == null || id.isEmpty) {
            print("⚠️ walletHistoryId bị null hoặc rỗng");
            return;
          }
          await router.push(
            RidePointDetailRoute(transactionId: id),
          );
          break;
        case NotificationIconType.trueValue:
        case NotificationIconType.falseValue:
        case NotificationIconType.car:
          await router.push(ActivityTripDetailRoute(tripId: notifi.tripId));
          break;
        case NotificationIconType.document:
          await router.push(const AvailableDepositTripRoute());
          break;
        default:
          print("⚠️ Không xác định được loại thông báo: ${notifi.iconType}");
      }
    });
  }
}
