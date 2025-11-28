enum TripHistoryStatus {
  WAITING('waiting', 'Đang tìm tài xế'),
  CANCELED('canceled', 'Đã hủy'),
  COMPLETED('completed', 'Hoàn thành'),
  LOOKING('looking', 'Đang tìm'),
  FOUND('found', 'Đã tìm thấy'),
  COMING('coming', 'Đang tới'),
  PROGRESS('progress', 'Đang thực hiện');

  final String apiValue;
  final String label;
  const TripHistoryStatus(this.apiValue, this.label);

  static TripHistoryStatus? fromApiValue(String? value) {
    return TripHistoryStatus.values.firstWhere(
      (e) => e.apiValue == value,
      orElse: () => TripHistoryStatus.CANCELED,
    );
  }
}