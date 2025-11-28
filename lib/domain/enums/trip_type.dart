enum TripType {
  NONE('none', 'Loại cuốc xe'), // thêm mới
  TOUR('tour', 'Đặt xe theo tour'),
  AIRPORT('airport', 'Đặt xe sân bay'),
  INSTANT('instant', 'Đặt xe đi ngay');

  const TripType(this.value, this.title);

  final String value;
  final String title;

  static TripType fromValue(String? value) {
    return TripType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => TripType.NONE, // mặc định là NONE
    );
  }

  static TripType fromTitle(String? title) {
    return TripType.values.firstWhere(
      (e) => e.title == title,
      orElse: () => TripType.NONE,
    );
  }
}
