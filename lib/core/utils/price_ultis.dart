import 'package:intl/intl.dart';

String formatCurrency(num amount) {
  final format =
      NumberFormat.currency(locale: 'vi_VN', symbol: 'đ', decimalDigits: 0);
  return format.format(amount);
}
