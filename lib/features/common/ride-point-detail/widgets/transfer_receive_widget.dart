// import 'package:carbooking/core/constants/app_color.dart';
// import 'package:carbooking/core/constants/app_padding.dart';
// import 'package:carbooking/core/constants/app_sizes.dart';
// import 'package:carbooking/core/constants/app_style.dart';
// import 'package:carbooking/core/extensions/build_context_extension.dart';
// import 'package:carbooking/core/utils/datetime_utils.dart';
// import 'package:carbooking/core/widgets/common/custom_wallet_widget.dart';
// import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
// import 'package:carbooking/core/widgets/divider/custom_divider.dart';
// import 'package:carbooking/core/widgets/status/status_widget.dart';
// import 'package:carbooking/core/widgets/text/custom_text.dart';
// import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/deposit_transaction_entity.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/receive_transaction_entity.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/transaction_detai_entity.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/trip_transaction_entity.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/withdraw_transaction_entity.dart';
// import 'package:carbooking/domain/enums/trip_status.dart';
// import 'package:flutter/widgets.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';

// class TransferReceiveWidget extends StatelessWidget {
//   final ReceiveTransactionEntity? transactionDetailEntity;
//   const TransferReceiveWidget({super.key, this.transactionDetailEntity});

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: AppPadding.viewPaddingHori16Veti24,
//       children: [
//         TextRowSpaceWidget(
//           leftText: 'Mã giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: transactionDetailEntity?.id ?? '',
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Loại giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: 'Chuyển điểm',
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Điểm khấu trừ',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: '+ ${transactionDetailEntity?.amount.toString()} điểm',
//           rightTextStyle: AppStyle.heading18SemiBoldPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Hình thức',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightWidget: CustomWalletWidget(),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Trạng thái thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightWidget: Container(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSizes.width.w12, vertical: AppSizes.height.h2),
//             decoration: BoxDecoration(
//                 color: transactionDetailEntity?.status.color ?? AppColor.red500,
//                 borderRadius: BorderRadius.circular(AppSizes.square.r99)),
//             child: CustomText(transactionDetailEntity?.status.value ?? 'Đã hủy',
//                 style: AppStyle.heading15SemiBoldWhite),
//           ),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               transactionDetailEntity?.executionTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         CustomDivider(height: 32.0),
//         TextRowSpaceWidget(
//             leftText: 'Tên người nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: transactionDetailEntity?.senderName ?? 'Nguyễn Văn A'),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Mã tài khoản người nhận',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: transactionDetailEntity?.id ?? '879818238219',
//           rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
//         )
//       ],
//     );
//   }
// }
