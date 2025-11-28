enum TripScope {
  // ignore: constant_identifier_names
  INTERPROVINCIAL("Liên tỉnh", "interprovincial"),
  INTRACITY("Nội thành", "intracity");

  const TripScope(this.title, this.value);

  final String title;
  final String value;

  static TripScope fromValue(String? value) {
    return TripScope.values.firstWhere(
      (type) => type.value == value,
      orElse: () => TripScope.INTRACITY,
    );
  }

  /// Danh sách 34 tỉnh/thành phố Việt Nam (mới gộp, đã rút gọn tên)
  static const List<String> provinces = [
    "Tuyên Quang",
    "Cao Bằng",
    "Lai Châu",
    "Lào Cai",
    "Thái Nguyên",
    "Điện Biên",
    "Lạng Sơn",
    "Sơn La",
    "Phú Thọ",
    "Bắc Ninh",
    "Quảng Ninh",
    "Hà Nội",
    "Hải Phòng",
    "Hưng Yên",
    "Ninh Bình",
    "Thanh Hóa",
    "Nghệ An",
    "Hà Tĩnh",
    "Quảng Trị",
    "Huế",
    "Đà Nẵng",
    "Quảng Ngãi",
    "Gia Lai",
    "Đắk Lắk",
    "Khánh Hòa",
    "Lâm Đồng",
    "Đồng Nai",
    "Tây Ninh",
    "Hồ Chí Minh",
    "Đồng Tháp",
    "An Giang",
    "Vĩnh Long",
    "Cần Thơ",
    "Cà Mau",
  ];
}
