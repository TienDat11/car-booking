// ignore_for_file: constant_identifier_names

enum TypePrice {
  CASH("Theo số tiền", "cash"),
  PERCENT("Theo %", "percent");

  const TypePrice(this.title, this.value);

  final String title;
  final String value;

  static TypePrice fromValue(String? value) {
    return TypePrice.values.firstWhere(
      (type) => type.value == value,
      orElse: () => TypePrice.CASH,
    );
  }

  /// Danh sách phần trăm hỗ trợ khi chọn PERCENT
  static List<int> get percentOptions => [5, 10, 15, 20, 25, 30, 40, 50];
}
