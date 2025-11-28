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
// import 'package:carbooking/domain/entities/wallet/transaction-detail/transaction_detai_entity.dart';
// import 'package:carbooking/domain/entities/wallet/transaction-detail/trip_transaction_entity.dart';
// import 'package:carbooking/domain/enums/trip_status.dart';
// import 'package:flutter/widgets.dart';

// class TransactionTripDetail extends StatelessWidget {
//   final TripTransactionEntity? tripTransactionEntity;
//   const TransactionTripDetail({
//     super.key,
//     this.tripTransactionEntity,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: AppPadding.viewPaddingHori16Veti24,
//       children: [
//         TextRowSpaceWidget(
//           leftText: 'Mã giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: tripTransactionEntity?.id ?? '',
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
//           rightText:
//               '${context.isDriver ? '-' : '+'} ${tripTransactionEntity?.amount.toString()} điểm',
//           rightTextStyle: context.isDriver
//               ? AppStyle.heading18SemiBoldTextPrimary
//               : AppStyle.heading18SemiBoldPrimary,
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
//                 color: tripTransactionEntity?.status.color ?? AppColor.red500,
//                 borderRadius: BorderRadius.circular(AppSizes.square.r99)),
//             child: CustomText(tripTransactionEntity?.status.value ?? 'Đã hủy',
//                 style: AppStyle.heading15SemiBoldWhite),
//           ),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               tripTransactionEntity?.requestTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         CustomDivider(),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian đón khách',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               tripTransactionEntity?.pickupTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian trả khách',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(
//               tripTransactionEntity?.dropoffTime ?? DateTime.now()),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         PickupDropoffWidget(
//             pickupAddress: tripTransactionEntity?.pickupLocation ??
//                 'Lô 22-23 B1.17 Khu TĐC Phước Lý, 2, Đinh Liệt, Hoà An, Cẩm Lệ, Đà Nẵng 550000, Vietnam',
//             dropoffName: tripTransactionEntity?.destinationName ??
//                 'Cảng hàng không quốc tế Đà Nẵng',
//             dropoffAddress: tripTransactionEntity?.destination ??
//                 'Hòa Thuận Tây, Quận Hải Châu, Thành phố Đà Nẵng, Việt Nam'),
//       ],
//     );
//   }
// }
