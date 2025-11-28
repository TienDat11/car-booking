enum TransactionType {
  WITHDRAW(
    'withdraw',
    'Rút tiền',
  ),
  DEPOSIT(
    'deposit',
    'Nạp tiền',
  ),
  TRANSFER(
    'transfer',
    'Chuyển tiền',
  ),
  DRIVE(
    'drive',
    'Lái xe',
  ),
  SUBSCRIPTION(
    'subscription',
    'Đăng ký gói',
  ),
  RIDE(
    'ride',
    'Chuyến đi',
  );

  const TransactionType(this.value, this.title);

  final String value;
  final String title;

  static TransactionType fromValue(String? value) {
    return TransactionType.values.firstWhere(
      (e) => e.value == value?.toLowerCase(),
      orElse: () => TransactionType.WITHDRAW,
    );
  }
}
