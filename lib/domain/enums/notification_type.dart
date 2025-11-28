// domain/enums/notification_type.dart
import 'package:carbooking/core/constants/app_svgs.dart';

/// Các loại thông báo trong hệ thống
enum NotificationType {
  instant("instant", "Thông báo tức thì", AppSvgs.sedanSvg),
  airport("airport", "Sân bay", AppSvgs.sedanSvg),
  tour("tour", "Tour du lịch", AppSvgs.sedanSvg),
  package("package", "Gói dịch vụ", AppSvgs.tickSquareSuccess),
  chat("chat", "Tin nhắn", AppSvgs.message),
  wallet("wallet", "Ví tiền", AppSvgs.navWalletIcSvg),
  plus("plus", "Cộng", AppSvgs.walletPlusPoint),
  minus("minus", "Trừ", AppSvgs.walletpointsSvg),
  deposit("deposit", "Nạp tiền", AppSvgs.walletPlusPoint),
  listDeposit("list-deposit", "Danh sách nạp tiền", AppSvgs.walletpointsSvg);

  const NotificationType(this.value, this.title, this.icon);

  final String value;
  final String title;
  final String icon;

  /// Parse từ value (string) -> enum
  static NotificationType fromValue(String? value) {
    return NotificationType.values.firstWhere(
      (s) => s.value == value,
      orElse: () => NotificationType.instant,
    );
  }

  /// Serialize enum -> string
  String toJson() => value;

  /// Deserialize string -> enum
  static NotificationType fromJson(String value) => fromValue(value);
}
