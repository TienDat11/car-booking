import 'package:flutter/material.dart';

class TimePicker {
  static Future<DateTime?> showDatePickerDialog(BuildContext context) async {
    final DateTime now = DateTime.now();
    return await showDatePicker(
      context: context,
      initialDate: now,
      locale: const Locale('vi', 'VN'),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
  }

  /// Chọn giờ và phút (hiển thị 24h)
  static Future<TimeOfDay?> showTimePickerDialog(BuildContext context) async {
    final TimeOfDay now = TimeOfDay.now();
    return await showTimePicker(
      context: context,
      initialTime: now,
      initialEntryMode: TimePickerEntryMode.dialOnly,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
  }

  /// Chọn cả ngày và giờ (DateTime)
  static Future<DateTime?> showDateTimePickerDialog(
      BuildContext context) async {
    final DateTime? date = await showDatePickerDialog(context);
    if (date == null) return null;

    final TimeOfDay? time = await showTimePickerDialog(context);
    if (time == null) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }
}
