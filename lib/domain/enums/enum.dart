// ignore_for_file: constant_identifier_names

enum UserType {
  DRIVER("driver", "Tài xế"),
  PARTNER("partner", "Đối tác"),
  ADMIN("admin", "Quản trị viên");

  const UserType(this.value, this.title);

  final String value;
  final String title;
  static UserType fromValue(String value) {
    return UserType.values.firstWhere(
      (status) => status.value == value,
      orElse: () => UserType.DRIVER,
    );
  }
}

// enum VehicleType {
//   FOUR_SEAT("Xe 4 chỗ", "4_seat"),
//   SEVEN_SEAT("Xe 7 chỗ", "7_seat");

//   const VehicleType(this.title, this.value);
//   final String title;
//   final String value;
//   static VehicleType fromValue(String? value) {
//     return VehicleType.values.firstWhere(
//       (status) => status.value == value,
//       orElse: () => VehicleType.FOUR_SEAT,
//     );
//   }
// }
enum VehicleType {
  FOUR_SEAT("Xe 4 chỗ", "4_seat"),
  SEVEN_SEAT("Xe 7 chỗ", "7_seat");

  const VehicleType(this.title, this.value);
  final String title;
  final String value;

  /// Factory tĩnh để tạo từ value
  static VehicleType fromValue(String? value) {
    return VehicleType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => VehicleType.FOUR_SEAT,
    );
  }

  /// Factory tĩnh để tạo từ title
  static VehicleType fromTitle(String? title) {
    return VehicleType.values.firstWhere(
      (e) => e.title == title,
      orElse: () => VehicleType.FOUR_SEAT,
    );
  }
}

enum PaymentType {
  POINT,
  CASH;

  static PaymentType fromValue(String value) {
    return PaymentType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => PaymentType.defaultValue(),
    );
  }

  static PaymentType defaultValue() {
    return PaymentType.CASH;
  }
}

enum DriverStatus {
  IDLE,
  FINDING_TRIP,
  PICKING_UP,
  ON_TRIP,
  OFFLINE,
}
