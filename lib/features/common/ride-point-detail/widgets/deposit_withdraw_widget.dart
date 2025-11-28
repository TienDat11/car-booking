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
// import 'package:carbooking/domain/enums/trip_status.dart';
// import 'package:flutter/widgets.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';

// class DepositWithdrawWidget extends StatelessWidget {
//   final TransactionDetailEntity? depositTransactionEntity;
//   const DepositWithdrawWidget({super.key, this.depositTransactionEntity});

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: AppPadding.viewPaddingHori16Veti24,
//       children: [
//         TextRowSpaceWidget(
//           leftText: 'Mã giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: depositTransactionEntity?.id ?? '',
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
//           rightText: '+ ${depositTransactionEntity?.amount.toString()} điểm',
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
//                 color:
//                     depositTransactionEntity?.status.color ?? AppColor.red500,
//                 borderRadius: BorderRadius.circular(AppSizes.square.r99)),
//             child: CustomText(
//                 depositTransactionEntity?.status.value ?? 'Đã hủy',
//                 style: AppStyle.heading15SemiBoldWhite),
//           ),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian yêu cầu',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               depositTransactionEntity?.requestTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               depositTransactionEntity?.executionTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         if (depositTransactionEntity is WithdrawTransactionEntity) ...[
//           CustomDivider(height: 32.0),
//           TextRowSpaceWidget(
//             leftText: 'Tên người nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(
//                 depositTransactionEntity?.executionTime ?? DateTime.now()),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Tài khoản nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(
//                 depositTransactionEntity?.executionTime ?? DateTime.now()),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Ngân hàng',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(
//                 depositTransactionEntity?.executionTime ?? DateTime.now()),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         ]
//       ],
//     );
//   }
// }
