extension StringUtils on String? {
  bool get isNullOrEmpty {
    if (this == null || this!.isEmpty) return true;
    return false;
  }
}

extension AddressExtension on String {
  String get firstPart {
    if (isEmpty) return '';
    return split(',').first.trim();
  }
}
