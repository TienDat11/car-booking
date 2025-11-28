// Flutter imports:
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

part 'renew_driver_activity_success_screen_mixin.dart';

@RoutePage()
class RenewDriverActivitySuccessScreen extends StatefulWidget {
  final String subscriptionType;
  final String packageTitle;
  final String period;
  final int point;

  const RenewDriverActivitySuccessScreen({
    super.key,
    required this.subscriptionType,
    required this.packageTitle,
    required this.period,
    required this.point,
  });

  @override
  State<RenewDriverActivitySuccessScreen> createState() =>
      _RenewDriverActivitySuccessScreenState();
}

class _RenewDriverActivitySuccessScreenState
    extends State<RenewDriverActivitySuccessScreen> {
  late final String formattedPeriod;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    final endDate = DateTime.tryParse(widget.period) ?? now;
    final type = SubscriptionType.fromValue(widget.subscriptionType);

    formattedPeriod = _formatPeriod(type, now, endDate);
  }

  String _formatPeriod(
    SubscriptionType type,
    DateTime startDate,
    DateTime endDate,
  ) {
    if (type == SubscriptionType.monthly_subscription) {
      // 👉 Gói tháng: hiện từ hôm nay đến ngày kết thúc
      return '${DatetimeUtils.formatDate(startDate)} - ${DatetimeUtils.formatDate(endDate)}';
    } else {
      // 👉 Gói ngày: chỉ hiện ngày kết thúc
      return DatetimeUtils.formatDate(endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w16)
            .copyWith(top: context.paddingTop + AppSizes.height.h20),
        children: [
          SuccessWidget(
            title: 'Gia hạn thành công',
            content:
                'Đã thực hiện gia hạn hoạt động thành công. Bật nhận cuốc để kiếm thêm thu nhập ngay!',
          ),
          CustomDivider(height: AppSizes.height.h48),
          TextRowSpaceWidget(
            leftText: 'Gia hạn hoạt động',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: widget.packageTitle,
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Kỳ hạn hoạt động',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: formattedPeriod,
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Điểm gia hạn',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: '- ${widget.point.toString()} điểm',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Trở về trang chủ',
          onPressed: () {
            context.router.replaceAll([MainRoute()]);
          },
        ),
      ),
    );
  }
}
