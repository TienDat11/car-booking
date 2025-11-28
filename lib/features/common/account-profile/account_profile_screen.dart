// Flutter imports:
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:carbooking/features/common/account-profile/bloc/account_profile_bloc.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/profile_card_widget.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/status/status_badge_widget.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'account_profile_screen_mixin.dart';

@RoutePage()
class AccountProfileScreen extends StatefulWidget {
  const AccountProfileScreen({super.key});

  @override
  State<AccountProfileScreen> createState() => _AccountProfileScreenState();
}

class _AccountProfileScreenState extends State<AccountProfileScreen>
    with AccountProfileScreenMixin {
  late AccountProfileBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<AccountProfileBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AccountProfileEvent.initial());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // ✅ khi back về trả về true cho AccountScreen
        context.router.pop(true);
        return false;
      },
      child: BaseView.bloc(
        bloc: _bloc,
        appBar: CustomSmallAppbar(
          title: 'Thông tin tài khoản',
          onBack: () {
            context.router.pop(true);
          },
        ),
        body: BlocBuilder<AccountProfileBloc, AccountProfileState>(
          bloc: _bloc,
          builder: (context, state) {
            final user = state.user;
            if (user == null) {
              return const Center(
                child: Text("Không tìm thấy thông tin người dùng"),
              );
            }
            return BlocSelector<AccountProfileBloc, AccountProfileState, bool>(
              selector: (state) => state.checkSatus?.enabled ?? false,
              builder: (context, enabled) {
                print('userType: ${user.userType}');
                return ListView(
                  padding: AppPadding.viewPaddingHori16Veti24,
                  children: [
                    ProfileCardWidget(user: user),
                    SizedBox(height: AppSizes.height.h16),
                    _buildTextRowItem(
                      leftText: 'Loại tài khoản',
                      rightText: user.role.title,
                    ),
                    SizedBox(height: AppSizes.height.h16),

                    if (context.isDriver) ...[
                      _buildTextRowItem(
                        leftText: 'Loại xe',
                        rightText: user.vehicleType.title,
                      ),
                      SizedBox(height: AppSizes.height.h16),
                      _buildTextRowItem(
                        leftText: 'Hãng xe',
                        rightText: user.vehicleBrand,
                      ),
                      SizedBox(height: AppSizes.height.h16),
                      _buildTextRowItem(
                        leftText: 'Biển số xe',
                        rightText: user.licensePlate,
                      ),
                      SizedBox(height: AppSizes.height.h16),
                      _buildTextRowItem(
                        leftText: 'Màu xe',
                        rightText: user.vehicleColor,
                      ),
                      SizedBox(height: AppSizes.height.h16),
                    ],

                    _buildTextRowItem(
                      leftText: 'Thời gian đăng ký',
                      rightText: DatetimeUtils.formatDateTime(
                        user.createdAt,
                      ),
                    ),
                    SizedBox(height: AppSizes.height.h16),
                    _buildStatusItem(accountStatus: user.status),
                    SizedBox(height: AppSizes.height.h16),

                    // ✅ chỉ show khi driver và enabled = true
                    if (context.isDriver && enabled && user.userType != 'admin')
                      ..._buildDriverInfo(user),
                  ],
                );
              },
            );
          },
        ),
        bottomNavigationBar:
            BlocBuilder<AccountProfileBloc, AccountProfileState>(
          bloc: _bloc,
          builder: (context, state) {
            final user = state.user;
            final enabled = state.checkSatus?.enabled ?? false;
            final canRenew =
                context.isDriver && enabled && (user?.autoRenewal == false);
            return CustomBottomBar(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (canRenew) ...[
                    CustomButton(
                      text: 'Gia hạn hoạt động',
                      onPressed: () {
                        context.router.push(RenewDriverActivityRoute());
                      },
                    ),
                    SizedBox(height: AppSizes.height.h16),
                  ],
                  CustomButton(
                    text: 'Chỉnh sửa thông tin',
                    backgroundColor: context.isDriver
                        ? AppColor.neutral900
                        : AppColor.primary,
                    onPressed: onTapProfileEdit,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextRowItem(
      {required String leftText, required String rightText}) {
    return TextRowSpaceWidget(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      leftText: leftText,
      leftTextStyle: AppStyle.body15RegularTextPrimary,
      rightText: rightText,
      rightTextStyle: AppStyle.body15RegularTextPrimary,
    );
  }

  Widget _buildStatusItem({AccountStatus? accountStatus}) {
    return TextRowSpaceWidget(
      leftText: 'Trạng thái hoạt động',
      leftTextStyle: AppStyle.body15RegularTextPrimary,
      rightWidget: Baseline(
          baseline: 15,
          baselineType: TextBaseline.alphabetic,
          child:
              StatusBadgeWidget(status: accountStatus ?? AccountStatus.ACTIVE)),
    );
  }

  Widget _buildSetAutoRenewal({
    required bool isAutoRenew,
    required BuildContext context,
  }) {
    return TextRowSpaceWidget(
      leftText: 'Tự động gia hạn',
      leftTextStyle: AppStyle.body15RegularTextPrimary,
      rightWidget: SizedBox(
        width: 36,
        height: 24,
        child: FittedBox(
          fit: BoxFit.fill,
          child: Switch(
            value: isAutoRenew,
            activeColor: Colors.white,
            activeTrackColor: AppColor.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppColor.neutral200,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            onChanged: (value) async {
              final user = _bloc.state.user;
              if (user == null) return;

              if (isAutoRenew && !value) {
                final result =
                    await context.router.push<bool>(AutoRenewalOffRoute());
                if (result == true) {
                  _bloc.add(AccountProfileEvent.autoRenewal(
                    userId: user.id,
                    isAutoRenew: false,
                  ));
                }
              } else if (!isAutoRenew && value) {
                _bloc.add(AccountProfileEvent.autoRenewal(
                  userId: user.id,
                  isAutoRenew: true,
                ));
              }
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildDriverInfo(UserEntity user) {
    if (user.status == AccountStatus.SUSPENDED) {
      return [
        _buildTextRowItem(
          leftText: 'Thời gian khoá',
          rightText: DatetimeUtils.formatDateTime(
            user.lockedAt,
          ),
        ),
        SizedBox(height: AppSizes.height.h16),
        _buildTextRowItem(
          leftText: 'Lý do khoá',
          rightText: user.lockedReason,
        ),
      ];
    }

    return [
      if (user.subscriptionType != null) ...[
        _buildTextRowItem(
          leftText: 'Loại hoạt động',
          rightText: user.subscriptionType!.title,
        ),
        SizedBox(height: AppSizes.height.h16),
      ],
      if (user.subscriptionEndDate != null) ...[
        _buildTextRowItem(
          leftText: 'Kỳ hạn hoạt động',
          rightText: DatetimeUtils.formatDateTime(
            user.subscriptionEndDate,
          ),
        ),
        SizedBox(height: AppSizes.height.h16),
      ],
      _buildSetAutoRenewal(
        isAutoRenew: user.autoRenewal,
        context: context,
      ),
    ];
  }

  @override
  void onTapProfileEdit() async {
    final result = await context.router.push<bool>(AccountProfileEditRoute());
    if (result == true) {
      _bloc.add(AccountProfileEvent.initial());
    }
  }
}
