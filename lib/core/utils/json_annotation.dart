// lib/converters/utc_date_converter.dart
import 'package:json_annotation/json_annotation.dart';

const UtcDateTimeConverter utcDateTimeConverter = UtcDateTimeConverter._();

class UtcDateTimeConverter implements JsonConverter<DateTime, String> {
  const UtcDateTimeConverter._();

  @override
  DateTime fromJson(String json) => DateTime.parse(json).toLocal();

  @override
  String toJson(DateTime dateTime) {
    // ✅ LUÔN trả về UTC + .000Z
    return dateTime.toUtc().toIso8601String();
  }
}
