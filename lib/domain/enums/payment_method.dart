// ignore_for_file: constant_identifier_names

enum PaymentMethod {
  WALLET_POINT("Ví điểm", "wallet"),
  CASH("Tiền mặt", "cash"),
  CARD("Thẻ", "card");

  const PaymentMethod(this.title, this.value);

  final String title;
  final String value;

  static PaymentMethod fromValue(String? value) {
    return PaymentMethod.values.firstWhere(
      (method) => method.value == value,
      orElse: () => PaymentMethod.WALLET_POINT,
    );
  }
}
