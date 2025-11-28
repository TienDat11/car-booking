// Flutter imports:
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:carbooking/domain/enums/transaction_status.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:carbooking/features/common/ride-point-detail/bloc/ride_point_detail_bloc.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class RidePointDetailScreen extends StatefulWidget {
  final String transactionId;
  
  const RidePointDetailScreen({
    super.key,
    required this.transactionId,
  });

  @override
  State<RidePointDetailScreen> createState() => _RidePointDetailScreenState();
}

class _RidePointDetailScreenState extends State<RidePointDetailScreen> {
  late RidePointDetailBloc _bloc;

  @override
  void initState() {
    _bloc = di.get();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(RidePointDetailEvent.initial(
          widget.transactionId));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: const CustomSmallAppbar(title: 'Thông tin giao dịch'),
      body: BlocBuilder<RidePointDetailBloc, RidePointDetailState>(
        builder: (context, state) {
          final transaction = state.walletHistoryDetail;

          if (transaction == null) return const SizedBox();
          final type = transaction.type;

          return SingleChildScrollView(
            padding: AppPadding.viewPaddingHori16Veti24,
            child: Column(
              spacing: AppSizes.height.h16,
              children: [
                _buildTransactionCode(transaction.transactionId.code),

                // ✅ Truyền đúng biến transaction vào
                if (type != WalletTransactionType.DRIVE &&
                    type != WalletTransactionType.BOOKING)
                  _buildWalletTransactionType(transaction),

                _buildTransactionPoint(transaction.point, type),

                if (type == WalletTransactionType.DRIVE ||
                    type == WalletTransactionType.BOOKING)
                  _buildWalletRow(),

                _buildTransactionStatus(transaction.transactionId.status),

                if (type != WalletTransactionType.TRANSFER &&
                    type != WalletTransactionType.RECEIVED &&
                    type != WalletTransactionType.SUBSCRIPTION)
                  _buildRequestTime(
                      transaction.transactionId.timeRequested, type),

                _buildExecutedTime(transaction.transactionId.updatedAt),

                if (type != WalletTransactionType.DEPOSIT &&
                    type != WalletTransactionType.SUBSCRIPTION)
                  const CustomDivider(height: 0),

                if (type == WalletTransactionType.TRANSFER ||
                    type == WalletTransactionType.RECEIVED) ...[
                  ..._buildTransferReceivedInfo(
                    type,
                    type == WalletTransactionType.TRANSFER
                        ? transaction.transactionId.userAcceptData.fullName
                        : transaction.transactionId.userRequestData.fullName,
                    type == WalletTransactionType.TRANSFER
                        ? transaction.transactionId.userAcceptData.phone
                        : transaction.transactionId.userRequestData.phone,
                  ),
                ],
                if (type == WalletTransactionType.WITHDRAW) ...[
                  ..._buildWithdrawInfo(
                    transaction.transactionId.receiverName,
                    transaction.transactionId.receiverAccountNumber,
                    transaction.transactionId.receiverBankName,
                  ),
                ],

                if (type == WalletTransactionType.DRIVE ||
                    type == WalletTransactionType.BOOKING) ...[
                  ..._buildDriveInfo(
                      DatetimeUtils.formatDateTime(
                          transaction.transactionId.timePickup),
                      DatetimeUtils.formatDateTime(
                          transaction.transactionId.timeDropOff)),
                  PickupDropoffWidget(
                    pickupAddress:
                        transaction.tripId.pickupLocationId.address,
                    dropoffAddress:
                        transaction.tripId.dropoffLocationId.address,
                  ),
                ],
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomOutlinedButton(
          text: 'Liên hệ Admin',
          icon: context.isDriver ? AppSvgs.adminHelpIc : AppSvgs.callIcSvg,
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _buildTransactionCode(String? code) => TextRowSpaceWidget(
        leftText: 'Mã giao dịch',
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: code ?? '',
        rightTextStyle: AppStyle.body15RegularTextPrimary,
      );

  /// ✅ Hiển thị loại giao dịch (bao gồm subscription)
  Widget _buildWalletTransactionType(WalletHistoryEntity walletHistory) {
    final type = walletHistory.type;
    final subscriptionType = walletHistory.subscriptionType;

    if (type == WalletTransactionType.DRIVE ||
        type == WalletTransactionType.BOOKING) {
      return const SizedBox();
    }

    String rightText;

    if (type == WalletTransactionType.SUBSCRIPTION) {
      switch (subscriptionType) {
        case SubscriptionType.daily_subscription:
          rightText = 'Gia hạn hoạt động - Gói ngày';
          break;
        case SubscriptionType.monthly_subscription:
          rightText = 'Gia hạn hoạt động - Gói tháng';
          break;
        default:
          rightText = 'Gia hạn hoạt động';
      }
    } else {
      rightText = type.detail;
    }

    return TextRowSpaceWidget(
      leftText: 'Loại giao dịch',
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightText: rightText,
      rightTextStyle: AppStyle.body15RegularTextPrimary,
    );
  }

  Widget _buildTransactionPoint(int? point, WalletTransactionType type) {
    final isMinus = type == WalletTransactionType.DRIVE ||
        type == WalletTransactionType.WITHDRAW ||
        type == WalletTransactionType.TRANSFER ||
        type == WalletTransactionType.SUBSCRIPTION;

    final sign = isMinus ? '-' : '+';
    final style = isMinus
        ? AppStyle.heading18SemiBoldTextPrimary
        : AppStyle.heading18SemiBoldPrimary;

    return TextRowSpaceWidget(
      leftText: 'Điểm khấu trừ',
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightText: '$sign ${point ?? 0} điểm',
      rightTextStyle: style,
    );
  }

  Widget _buildTransactionStatus(String? status) {
    if (status == null) return const SizedBox();
    final statusEnum = TransactionStatus.fromValue(status);
    return TextRowSpaceWidget(
      leftText: 'Trạng thái thực hiện',
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightWidget: Baseline(
        baseline: 15,
        baselineType: TextBaseline.alphabetic,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.width.w12,
            vertical: AppSizes.height.h2,
          ),
          decoration: BoxDecoration(
            color: statusEnum.backgroundColor,
            borderRadius: BorderRadius.circular(AppSizes.square.r99),
          ),
          child: CustomText(
            statusEnum.title,
            style: AppStyle.heading15SemiBoldWhite,
          ),
        ),
      ),
    );
  }

  Widget _buildRequestTime(DateTime? time, WalletTransactionType type) {
    if (time == null) return const SizedBox();
    return TextRowSpaceWidget(
      leftText: 'Thời gian yêu cầu',
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightText: DatetimeUtils.formatDateTime(time),
      rightTextStyle: AppStyle.body15RegularTextPrimary,
    );
  }

  Widget _buildExecutedTime(DateTime? time) {
    if (time == null) return const SizedBox();
    return TextRowSpaceWidget(
      leftText: 'Thời gian thực hiện',
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightText: DatetimeUtils.formatDateTime(time),
      rightTextStyle: AppStyle.body15RegularTextPrimary,
    );
  }

  List<Widget> _buildWithdrawInfo(
    String? receiverName,
    String? receiverAccountNumber,
    String? receiverBank,
  ) =>
      [
        TextRowSpaceWidget(
          leftText: 'Tên người nhận',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: receiverName ?? '',
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
        TextRowSpaceWidget(
          leftText: 'Tài khoản nhận',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: receiverAccountNumber ?? '',
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
        TextRowSpaceWidget(
          leftText: 'Ngân hàng',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: receiverBank ?? '',
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
      ];

  List<Widget> _buildTransferReceivedInfo(
    WalletTransactionType type,
    String? fullName,
    String? accountId,
  ) {
    final isTransfer = type == WalletTransactionType.TRANSFER;
    final labels = {
      'name': isTransfer ? 'Tên người nhận' : 'Tên người chuyển',
      'account': isTransfer ? 'Mã tài khoản nhận' : 'Mã tài khoản chuyển',
    };

    return [
      TextRowSpaceWidget(
        leftText: labels['name']!,
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: fullName ?? '',
        rightTextStyle: AppStyle.body15RegularTextPrimary,
      ),
      TextRowSpaceWidget(
        leftText: labels['account']!,
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: accountId ?? '',
        rightTextStyle: AppStyle.body15RegularTextPrimary,
      ),
    ];
  }

  List<Widget> _buildDriveInfo(
    String? timePickUp,
    String? timeDropOff,
  ) {
    return [
      TextRowSpaceWidget(
        leftText: 'Thời gian đón khách',
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: timePickUp ?? '',
        rightTextStyle: AppStyle.body15RegularTextPrimary,
      ),
      TextRowSpaceWidget(
        leftText: 'Thời gian trả khách',
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: timeDropOff ?? '',
        rightTextStyle: AppStyle.body15RegularTextPrimary,
      ),
    ];
  }

  Widget _buildWalletRow() {
    return TextRowSpaceWidget(
      leftText: 'Hình thức',
      rightWidget: Row(
        children: [
          CustomIcon(path: AppSvgs.walletPrimarySvg, size: AppSizes.square.r24),
          SizedBox(width: AppSizes.width.w12),
          CustomText('Ví điểm', style: AppStyle.body15RegularTextPrimary),
        ],
      ),
    );
  }
}
