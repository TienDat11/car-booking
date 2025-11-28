// Flutter imports:
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/ride-point/bloc/ride_point_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/card/custom_primary_light_card.dart';
import 'package:carbooking/core/widgets/card/transaction_item_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/appbar/custom_appbar.dart';

@RoutePage()
class RidePointScreen extends StatefulWidget {
  const RidePointScreen({super.key, required this.showback});

  final bool showback;

  @override
  State<RidePointScreen> createState() => _RidePointScreenState();
}

class _RidePointScreenState extends State<RidePointScreen> {
  late RidePointBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<RidePointBloc>();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RidePointEvent.initial());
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
      appBar: CustomAppbar(
        title: 'Ví điểm',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
        showBack: widget.showback,
        onBack: () => context.router.pop(),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _bloc.add(const RidePointEvent.initial());
        },
        child: ListView(
          padding: EdgeInsets.all(AppSizes.width.w16),
          children: [
            _buildPointCard(),
            SizedBox(height: AppSizes.height.h24),
            CustomCard(
              margin: EdgeInsets.all(0),
              child:
                  BlocSelector<RidePointBloc, RidePointState, _WalletHistoryView>(
                bloc: _bloc,
                selector: (state) => _WalletHistoryView(
                  walletHistory: state.walletHistory,
                  hasMore: state.hasMore,
                  isLoading: state.isLoading,
                ),
                builder: (context, view) {
                  return Column(
                    children: [
                      if (view.walletHistory.isNotEmpty) ...[
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: view.walletHistory.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () =>
                                  onTapDetail(view.walletHistory[index].id),
                              child: TransactionItemCard(
                                walletTransaction: view.walletHistory[index],
                              ),
                            );
                          },
                        ),
                        if (view.hasMore)
                          CustomButton.small(
                            text: view.isLoading ? 'Đang tải...' : 'Xem thêm',
                            height: AppSizes.height.h48,
                            isExpanded: false,
                            backgroundColor: AppColor.neutral900,
                            foregroundColor: AppColor.white,
                            onPressed: view.isLoading
                                ? null
                                : () {
                                    _bloc.add(const RidePointEvent.loadMore());
                                  },
                          ),
                      ] else
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: CustomText('Bạn chưa có giao dịch nào!'),
                        ),
                    ],
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildPointCard() {
    return BlocSelector<RidePointBloc, RidePointState, WalletEntity>(
      selector: (state) {
        if (state.wallet == null) {
          return WalletEntity(id: '1', point: 0, userId: '');
        }
        return state.wallet!;
      },
      builder: (context, wallet) {
        return CustomPrimaryLightCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText('Số điểm', style: AppStyle.body15RegularSecondary),
              SizedBox(height: AppSizes.height.h8),
              CustomText('${wallet.point} điểm',
                  style: AppStyle.k24BoldTextPrimary),
              SizedBox(height: AppSizes.height.h16),
              if (context.isDriver) ...[
                CustomButton(
                  text: 'Nạp điểm',
                  icon: AppSvgs.arrowUpSquareSvg,
                  height: AppSizes.height.h48,
                  onPressed: () => onTapAddPoint(wallet.point),
                ),
                SizedBox(height: AppSizes.height.h16),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                      child: CustomOutlinedButton.small(
                    text: 'Rút điểm',
                    icon: AppSvgs.arrowDownSquareSvg,
                    onPressed: () => onTapWithDraw(wallet.point),
                  )),
                  SizedBox(width: AppSizes.width.w12),
                  Flexible(
                    child: CustomButton.small(
                      text: 'Chuyển điểm',
                      icon: AppSvgs.arrowRightSquareSvg,
                      backgroundColor: AppColor.neutral900,
                      onPressed: () => onTapTransfer(wallet.point),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void onTapDetail(String transactionid) {
    context.router.push(RidePointDetailRoute(transactionId: transactionid,));
  }

 void onTapTransfer(int point) async {
  final result = await context.router.push(
    RidePointTransferRoute(point: point),
  );
  if (result == true) {
    // reload lại trang
    _bloc.add(const RidePointEvent.initial());
  }
}


  void onTapWithDraw(int point) {
    context.router.push(RidePointWithdrawRoute(point: point));
  }

  void onTapAddPoint(int point) {
    context.router.push(RidePointAddRoute(point: point));
  }
}

class _WalletHistoryView {
  final List<WalletHistoryEntity> walletHistory;
  final bool hasMore;
  final bool isLoading;

  _WalletHistoryView({
    required this.walletHistory,
    required this.hasMore,
    required this.isLoading,
  });
}
