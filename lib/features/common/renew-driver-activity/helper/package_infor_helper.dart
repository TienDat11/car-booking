import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:intl/intl.dart';

class PackageInfo {
  final String name;
  final String period;
  final int point;

  const PackageInfo({
    required this.name,
    required this.period,
    required this.point,
  });
}

extension SubscriptionTypeX on SubscriptionType {
  PackageInfo toPackageInfo({
    required int point,
    DateTime? startDate,
  }) {
    final now = startDate ?? DateTime.now();
    final endDate = now.add(Duration(days: days));
    final dateFormat = DateFormat('dd/MM/yyyy');

    String period;
    if (this == SubscriptionType.daily_subscription) {
      period = dateFormat.format(now);
    } else {
      period = '${dateFormat.format(now)} - ${dateFormat.format(endDate)}';
    }

    return PackageInfo(
      name: title,
      period: period,
      point: point,
    );
  }
}
