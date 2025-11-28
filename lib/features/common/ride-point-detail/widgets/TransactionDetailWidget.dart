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

// class TransactionDetailWidget extends StatelessWidget {
//   final TransactionDetailEntity entity;

//   const TransactionDetailWidget({super.key, required this.entity});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       // Tối ưu hơn ListView cho data tĩnh
//       padding: AppPadding.viewPaddingHori16Veti24,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildCommonSection(context),
//           _buildSpecificSection(context),
//         ],
//       ),
//     );
//   }

//   Widget _buildCommonSection(BuildContext context) {
//     final amountColor = entity.amount > 0 ? AppColor.green600 : AppColor.red500;
//     final amountSign = entity.amount > 0 ? '+' : '-';
//     return Column(
//       children: [
//         TextRowSpaceWidget(
//           leftText: 'Mã giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: entity.id,
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Loại giao dịch',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: entity.type.toString(),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Điểm khấu trừ',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: '$amountSign ${entity.amount.abs()} điểm',
//           rightTextStyle: AppStyle.heading18SemiBoldTextPrimary
//               .copyWith(color: amountColor),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Trạng thái thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightWidget: Container(
//             padding: EdgeInsets.symmetric(
//                 horizontal: AppSizes.width.w12, vertical: AppSizes.height.h2),
//             decoration: BoxDecoration(
//               color: _getStatusColor(entity.status.toString()),
//               borderRadius: BorderRadius.circular(AppSizes.square.r99),
//             ),
//             child: CustomText(entity.status.toString(),
//                 style: AppStyle.heading15SemiBoldWhite),
//           ),
//         ),
//         SizedBox(height: AppSizes.height.h16),
//         if (entity.requestTime != null)
//           TextRowSpaceWidget(
//             leftText: 'Thời gian yêu cầu',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(entity.requestTime!),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         SizedBox(height: AppSizes.height.h16),
//         TextRowSpaceWidget(
//           leftText: 'Thời gian thực hiện',
//           leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//           rightText: DatetimeUtils.formatDateTime(entity.executionTime),
//           rightTextStyle: AppStyle.body15RegularTextPrimary,
//         ),
//       ],
//     );
//   }

//   Widget _buildSpecificSection(BuildContext context) {
//     return entity.map(
//       deposit: (_) => const SizedBox.shrink(), // Không có fields riêng
//       subscription: (sub) => Column(
//         children: [
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Loại gói',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: sub.packageType,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         ],
//       ),
//       transfer: (trans) => Column(
//         children: [
//           CustomDivider(height: 32.0),
//           TextRowSpaceWidget(
//             leftText: 'Tên người nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: trans.receiverName,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Mã tài khoản người nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: trans.receiverAccount,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         ],
//       ),
//       withdraw: (withd) => Column(
//         children: [
//           CustomDivider(height: 32.0),
//           TextRowSpaceWidget(
//             leftText: 'Tên người nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: withd.receiverName,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Tài khoản nhận',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: withd.receiverAccount,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Ngân hàng',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: withd.bank,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         ],
//       ),
//       receive: (rec) => Column(
//         children: [
//           CustomDivider(height: 32.0),
//           TextRowSpaceWidget(
//             leftText: 'Tên người chuyển',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: rec.senderName,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Mã tài khoản người chuyển',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: rec.senderAccount,
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//         ],
//       ),
//       trip: (trip) => Column(
//         children: [
//           CustomDivider(height: 32.0),
//           TextRowSpaceWidget(
//             leftText: 'Hình thức',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightWidget: CustomWalletWidget(),
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Thời gian đón khách',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(trip.pickupTime),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           TextRowSpaceWidget(
//             leftText: 'Thời gian trả khách',
//             leftTextStyle: AppStyle.heading15SemiBoldSecondary,
//             rightText: DatetimeUtils.formatDateTime(trip.dropoffTime),
//             rightTextStyle: AppStyle.body15RegularTextPrimary,
//           ),
//           SizedBox(height: AppSizes.height.h16),
//           PickupDropoffWidget(
//             pickupAddress: trip.pickupLocation,
//             dropoffAddress: trip.destination,
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     // Thêm logic color dựa trên status, ví dụ từ screenshot: 'Hoàn thành' -> green
//     return status == 'Hoàn thành' ? AppColor.accentSuccess : AppColor.red500;
//   }
// }
