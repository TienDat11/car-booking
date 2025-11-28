// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/features/common/account-delete/bloc/account_delete_bloc.dart';
import 'package:carbooking/features/common/ride-point/bloc/ride_point_bloc.dart';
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
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'account_delete_screen_mixin.dart';

@RoutePage()
class AccountDeleteScreen extends StatefulWidget {
  const AccountDeleteScreen({super.key});

  @override
  State<AccountDeleteScreen> createState() => _AccountDeleteScreenState();
}

class _AccountDeleteScreenState extends State<AccountDeleteScreen>
    with AccountDeleteScreenMixin {
  late AccountDeleteBloc _bloc;

  @override
  void initState() {
    _bloc = di.get();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(
        title: 'Xác nhận xoá tài khoản',
        style: AppStyle.heading20BoldAccessAlert,
      ),
      body: ListView(
        padding: AppPadding.viewPaddingHori16Veti24,
        children: [
          CustomText(
            'Bạn có chắc chắn muốn xoá tài khoản không?',
            style: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          CustomText(
            ' • Việc xoá tài khoản là không thể hoàn tác. Sau khi xoá, bạn sẽ không thể đăng nhập hoặc sử dụng bất kỳ dịch vụ nào liên quan đến tài khoản này nữa',
            style: AppStyle.body15RegularTextPrimary2Italic,
          ),
          CustomText(
            ' • Tất cả dữ liệu liên quan đến tài khoản, bao gồm lịch sử sử dụng, thông tin cá nhân và các quyền lợi tích luỹ như điểm trong Ví điểm, sẽ bị xoá vĩnh viễn và không thể phục hồi.',
            style: AppStyle.body15RegularTextPrimary2Italic,
          ),
          SizedBox(height: AppSizes.height.h16),
          CustomText(
            'Vui lòng xác nhận để thực hiện xoá tài khoản.',
            style: AppStyle.body15RegularTextPrimary,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Xác nhận xoá tài khoản',
          backgroundColor: AppColor.accentAlert,
          onPressed: deleteAccountRequest,
        ),
      ),
    );
  }

  @override
  void deleteAccountRequest() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AccountDeleteEvent.deleteRequested());
    });
  }
}
