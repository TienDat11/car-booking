import 'package:intl/intl.dart';

class DatetimeUtils {
  static const String _pattern = 'dd/MM/yyyy HH:mm';
  static const String _patternDateOnly = 'dd/MM/yyyy';

  /// Format: DateTime → "dd/MM/yyyy HH:mm"
  static String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    return DateFormat(_pattern).format(dateTime.toLocal());
  }

  /// Format: DateTime → "dd/MM/yyyy"
  static String formatDate(DateTime? dateTime) {
    if (dateTime == null) return '';
    return DateFormat(_patternDateOnly).format(dateTime.toLocal());
  }

  /// Format: ISO String → "dd/MM/yyyy HH:mm"
  static String formatIsoDateTime(String? isoString) {
    if (isoString == null || isoString.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoString).toLocal();
      return DateFormat(_pattern).format(dt);
    } catch (_) {
      return isoString;
    }
  }

  /// Format: ISO String → "dd/MM/yyyy"
  static String formatIsoDate(String? isoString) {
    if (isoString == null || isoString.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoString).toLocal();
      return DateFormat(_patternDateOnly).format(dt);
    } catch (_) {
      return isoString;
    }
  }

  /// Format: DateTime → "hh:mm a" (giờ AM/PM)
  static String formatHourWithAmPm(DateTime? dateTime) {
    if (dateTime == null) return '';
    return DateFormat('hh:mm a').format(dateTime.toLocal());
  }

  /// Format: ISO String → "hh:mm a" (giờ AM/PM)
  static String formatIsoHourWithAmPm(String? isoString) {
    if (isoString == null || isoString.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoString).toLocal();
      return DateFormat('hh:mm a').format(dt);
    } catch (_) {
      return isoString;
    }
  }

  static Duration calculateTimeUntilWarning(
      DateTime? timeWarning, DateTime? pickupTime) {
    if (timeWarning == null || pickupTime == null) {
      return Duration.zero; // Nếu thiếu dữ liệu => 0
    }

    // Đưa cả hai về UTC để đảm bảo nhất quán múi giờ
    final start = timeWarning.toUtc();
    final end = pickupTime.toUtc();

    // Tính khoảng thời gian từ timeWarning -> pickupTime
    final duration = end.difference(start);

    // Nếu âm (tức là pickupTime < timeWarning) thì trả về 0
    return duration.isNegative ? Duration.zero : duration;
  }
}
