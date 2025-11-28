// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/features/common/role-selection/bloc/role_selection_bloc.dart';
import 'package:carbooking/features/common/role-selection/widgets/role_bar_widget.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/card/custom_radio_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

part 'role_selection_screen_mixin.dart';

@RoutePage()
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key, required this.authScreenType, this.showBack = true,});
  final AuthScreenType authScreenType;
  final bool showBack;

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen>
    with RoleSelectionScreenMixin {
  late RoleSelectionBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<RoleSelectionBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const InitialEvent());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        showBack: widget.showBack && context.router.canPop(),
        title: widget.authScreenType == AuthScreenType.register
            ? 'Đăng ký'
            : 'Đăng nhập',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
      ),
      body: BlocSelector<RoleSelectionBloc, RoleSelectionState, bool>(
          selector: (state) => state.isInitialLoading,
          builder: (context, isLoading) {
            if (isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16,
                vertical: AppSizes.height.h24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText('Bạn là?',
                      style: AppStyle.heading18SemiBoldTextPrimary),
                  SizedBox(height: AppSizes.height.h16),
                  BlocSelector<
                      RoleSelectionBloc,
                      RoleSelectionState,
                      ({
                        UserType roleSelected,
                        List<Map<String, dynamic>> roles
                      })>(
                    selector: (state) => (
                      roleSelected: state.userTypeSelected,
                      roles: state.roles
                    ),
                    builder: (context, data) {
                      return Expanded(
                        child: ListView.separated(
                          itemCount: data.roles.length,
                          itemBuilder: (context, index) {
                            final role = data.roles[index];
                            final isSelected =
                                role['value'] == data.roleSelected;

                            return CustomRadioCard(
                              onTap: () => onSelectRolePressed(role['value']),
                              isSelected: isSelected,
                              borderWidth: AppSizes.square.r2,
                              isBorder: true,
                              padding: EdgeInsets.all(AppSizes.square.r16),
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    role['image'] ?? AppSvgs.driverSvg,
                                  ),
                                  SizedBox(height: AppSizes.height.h8),
                                  CustomText(role['title'] ?? ''),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              SizedBox(height: AppSizes.height.h16),
                        ),
                      );
                    },
                  )
                ],
              ),
            );
          }),
      bottomNavigationBar:
          BlocSelector<RoleSelectionBloc, RoleSelectionState, UserType>(
        selector: (state) {
          return state.userTypeSelected;
        },
        builder: (context, role) {
          return RoleBarWidget(
              authScreenType: widget.authScreenType,
              onContinuePressed: () => onContinuePressed());
        },
      ),
    );
  }

  @override
  void onContinuePressed() {
    _bloc.add(OnpressContinueEvent());
    if (widget.authScreenType == AuthScreenType.login) {
      context.router.push(LoginRoute());
    } else {
      context.router.push(RegisterRoute());
    }
  }

  @override
  void onSelectRolePressed(UserType role) {
    _bloc.add(SelectRoleEvent(role));
  }
}
