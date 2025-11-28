import 'package:carbooking/core/constants/app_svgs.dart';

enum NotificationIconType {
  trueValue("true", AppSvgs.tickSquareSuccess),
  falseValue("false", AppSvgs.closeSquareSvg),
  car("car", AppSvgs.sedanSvg),
  wallet("wallet", AppSvgs.walletPlus),
  document("document", AppSvgs.document),
  message("message", AppSvgs.message),
  walletTrue("wallet-true", AppSvgs.walletDeposiWithdraw),
  walletFalse("wallet-false", AppSvgs.walletReject),
  walletBlue("wallet-blue", AppSvgs.walletPrimarySvg),
  autoRenewSuccess("auto-renew-success", AppSvgs.successRenew),
  autoRenewFailed("auto-renew-failed", AppSvgs.successCancelAutoRenewDriverActivity),
  autoRenewOn("auto-renew-on", AppSvgs.onAutoRenew),
  autoRenewOff("auto-renew-off", AppSvgs.offAutoRenew),
  subscriptionSuccess("subscription-success", AppSvgs.successAutoRenewDriverActivity);

  
  const NotificationIconType(this.value, this.icon);

  final String value;
  final String icon;

  static NotificationIconType fromValue(String? value) {
    return NotificationIconType.values.firstWhere(
      (s) => s.value == value,
      orElse: () => NotificationIconType.trueValue,
    );
  }

  String toJson() => value;

  static NotificationIconType fromJson(String value) => fromValue(value);
}
