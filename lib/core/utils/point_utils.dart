// core/utils/point_utils.dart
import 'package:carbooking/domain/enums/type_price.dart';
import 'package:intl/intl.dart';

class PointUtils {
  /// Mặc định: 1 điểm = 1000 VND
  static const int vndPerPoint = 1;

  /// Parse "250,000đ" -> 250000 (int, VND).
  static int parseMoneyToInt(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return 0;
    return int.tryParse(digits) ?? 0;
  }

  /// Format 250000 -> "250,000đ"
  static String formatMoneyFromInt(num? amount) {
    final formatter = NumberFormat('#,###', 'vi_VN');
    return '${formatter.format(amount ?? 0)}đ';
  }

  /// Chuyển VND -> điểm (double).
  static double amountToPoints(num amountVnd, {int ratio = vndPerPoint}) {
    if (amountVnd <= 0 || ratio <= 0) return 0.0;
    return amountVnd / ratio;
  }

  /// Clamp phần trăm về [0..100].
  static int clampPercent(int p) => p < 0 ? 0 : (p > 100 ? 100 : p);

  /// Tính điểm theo % (customerPriceVnd * percent / 100) rồi quy ra điểm.
  static double percentToPoints({
    required num customerPriceVnd,
    required int percent,
    int ratio = vndPerPoint,
  }) {
    final p = clampPercent(percent);
    final commissionVnd = customerPriceVnd * p / 100.0;
    return amountToPoints(commissionVnd, ratio: ratio);
  }

  /// Tính điểm theo loại (PERCENT/CASH).
  ///
  /// - Nếu PERCENT: dùng [percent] và [customerPriceVnd]
  /// - Nếu CASH:    bỏ qua [percent], dùng [commissionMoneyVnd]
  static double calcCommissionPoints({
    required TypePrice type,
    required num customerPriceVnd,
    required int percent,
    required num commissionMoneyVnd,
    int ratio = vndPerPoint,
  }) {
    switch (type) {
      case TypePrice.PERCENT:
        return percentToPoints(
          customerPriceVnd: customerPriceVnd,
          percent: percent,
          ratio: ratio,
        );
      case TypePrice.CASH:
        return amountToPoints(commissionMoneyVnd, ratio: ratio);
    }
  }

  /// (Tuỳ chọn) Quy đổi điểm -> VND
  static int pointsToAmount(num points, {int ratio = vndPerPoint}) {
    if (points <= 0 || ratio <= 0) return 0;
    return (points * ratio).round();
  }
}
