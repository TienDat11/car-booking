// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/base/app_bloc_builder.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/utils/loading_utils.dart';

class BaseView<B extends BaseBloc<BaseEvent, BaseState>>
    extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final B? bloc;
  final Widget body;

  final bool? resizeToAvoidBottomInset;
  final bool safeArea;
  final Widget? drawer;

  final bool baseLoading;

  const BaseView({
    super.key,
    this.appBar,
    this.bottomNavigationBar,
    required this.body,
    this.resizeToAvoidBottomInset,
    this.safeArea = false,
    this.bottomSheet,
    this.drawer,
    this.baseLoading = true,
  }) : bloc = null;

  const BaseView.bloc({
    super.key,
    this.appBar,
    this.bottomNavigationBar,
    required this.bloc,
    required this.body,
    this.resizeToAvoidBottomInset,
    this.safeArea = false,
    this.bottomSheet,
    this.drawer,
    this.baseLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    if (bloc != null) {
      return AppBlocBuilder<B>(
        bloc: bloc!,
        builder: (context, isLoading) {
          if (baseLoading) {
            if (isLoading) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                LoadingUtils.show(context);
              });
            } else {
              LoadingUtils.hide();
            }
          }

          return Scaffold(
              resizeToAvoidBottomInset: resizeToAvoidBottomInset,
              backgroundColor: AppColor.surfaceGrey,
              drawer: drawer,
              appBar: appBar,
              bottomNavigationBar: bottomNavigationBar,
              body: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => FocusScope.of(context).unfocus(),
                child: _getContent(),
              ),
              bottomSheet: bottomSheet);
        },
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: AppColor.surfaceGrey,
      appBar: appBar,
      drawer: drawer,
      bottomNavigationBar: bottomNavigationBar,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: _getContent(),
      ),
      bottomSheet: bottomSheet,
    );
  }

  Widget _getContent() {
    if (safeArea) {
      return SafeArea(child: body);
    }
    return body;
  }
}
