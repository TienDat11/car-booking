import 'package:carbooking/core/utils/datetime_utils.dart';

enum SubscriptionType {
  daily_subscription('Gói ngày', 'Gia hạn theo ngày', 1),
  monthly_subscription('Gói tháng/30 ngày', 'Gia hạn theo tháng', 30);

  final String title;
  final String desc;
  final int days;

  const SubscriptionType(this.title, this.desc, this.days);

  static SubscriptionType fromValue(String value) {
    return SubscriptionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => SubscriptionType.daily_subscription,
    );
  }

  String toValue() => name;
}
