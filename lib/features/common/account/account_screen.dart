// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/features/common/account/bloc/account_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/card/profile_card_widget.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/domain/enums/account_status.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late AccountBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<AccountBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AccountEvent.initial());
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  // --- Actions ---
  void onTapAccountProfile() async {
    final result = await context.router.push<bool>(const AccountProfileRoute());
    if (result == true) {
      _bloc.add(const AccountEvent.initial());
    }
  }

  void onTapHistory() {
    context.router.push(ActivityHistoryRoute(showBack: true));
  }

  void onTapLogout() {
    _bloc.add(const AccountEvent.logout());
  }

  void onTapChat(String userId) async {
    final result = await context.router.push(ChatRoute(currentUserId: userId));
    if (result == true && mounted) {
      _bloc.add(const AccountEvent.initial());
    }
  }

  void onTapSecurity() {
    context.router.push(const AccountSecurityRoute());
  }

  void onTapWallet() {
    context.router.push(RidePointRoute(showback: true));
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        title: context.isDriver ? 'Tài khoản Tài xế' : 'Tài khoản Đối tác',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
            horizontal: AppSizes.width.w16, vertical: AppSizes.height.h16),
        children: [
          BlocSelector<AccountBloc, AccountState,
              (UserEntity?, CheckRenewStatusEntity?)>(
            selector: (state) => (state.user, state.checkRenewStatus),
            builder: (context, data) {
              final (user, checkRenewStatus) = data;
              if (user == null) return const SizedBox.shrink();

              final isRenewEnabled = checkRenewStatus?.enabled ?? false;

              return ProfileCardWidget(
                user: user,
                onPressed: (context.isDriver && isRenewEnabled)
                    ? () => context.router.push(RenewDriverActivityRoute())
                    : null,
                accountStatus: user.status,
              );
            },
          ),
          SizedBox(height: AppSizes.height.h40),
          _buildAccountButton(
            icon: AppSvgs.profileIcSvg,
            text: 'Thông tin tài khoản',
            onPressed: onTapAccountProfile,
          ),
          SizedBox(height: AppSizes.height.h16),
          _buildAccountButton(
            icon: AppSvgs.security,
            text: 'Bảo mật',
            onPressed: onTapSecurity,
          ),
          SizedBox(height: AppSizes.height.h16),
          BlocSelector<AccountBloc, AccountState, (UserEntity?, bool, List<RoomsChatHistoryEntity>)>(
            selector: (state) => (state.user, state.hasUnreadMessage, state.chatRooms),
            builder: (context, data) {
              final (user, hasUnread, chatrooms) = data;
              if (user == null) return const SizedBox.shrink();

              return Stack(
                children: [
                  _buildAccountButton(
                    icon: AppSvgs.chatSvg,
                    text: 'Tin nhắn',
                    onPressed: () => onTapChat(user.id),
                  ),
                  if (hasUnread)
                    Positioned(
                      right: 12,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: CustomIcon(
                          path: AppSvgs.redDot,
                          size: AppSizes.square.r12,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          SizedBox(height: AppSizes.height.h16),
          _buildAccountButton(
            icon: AppSvgs.walletPrimarySvg,
            text: 'Ví điểm',
            onPressed: onTapWallet,
          ),
          SizedBox(height: AppSizes.height.h16),
          _buildAccountButton(
            icon: AppSvgs.acAtivityhistorSvg,
            text: 'Lịch sử hoạt động',
            onPressed: onTapHistory,
          ),
          SizedBox(height: AppSizes.height.h40),
          CustomOutlinedButton(
            icon: AppSvgs.logoutSvg,
            text: 'Đăng xuất',
            foregroundColor: AppColor.accentAlert,
            height: AppSizes.height.h48,
            onPressed: () {
              AppDialog.showConfirm(
                context,
                title: 'Đăng xuất',
                message: 'Bạn có chắc chắn muốn đăng xuất không?',
                confirmText: 'Đăng xuất',
                cancelText: 'Hủy',
                onConfirm: onTapLogout,
                barrierDismissible: true,
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildAccountButton({
    required String icon,
    required String text,
    void Function()? onPressed,
  }) {
    return CustomOutlinedButton(
      icon: icon,
      text: text,
      onPressed: onPressed,
      mainAxisAlignment: MainAxisAlignment.start,
      textStyle: AppStyle.body15RegularTextPrimary,
      height: AppSizes.height.h48,
    );
  }
}
