DateTime? dtFromJson(Object? value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String && value.trim().isNotEmpty) {
    return DateTime.tryParse(value);
  }
  return null;
}

String? dtToJson(DateTime? value) => value?.toIso8601String();

List<String> strListFromJson(Object? value) {
  if (value == null) return const [];
  if (value is List) {
    return value.whereType<String>().toList(growable: false);
  }
  return const [];
}
