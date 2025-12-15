// ignore_for_file: constant_identifier_names

enum CancelReasonType {
  CUSTOMER_CANCEL("Khách huỷ chuyến", "customer_cancel"),
  NO_CONTACT_CUSTOMER("Không liên hệ được khách", "no_contact_customer"),
  DRIVER_CANCEL("Lí do khẩn cấp từ tài xế", "driver_cancel"),
  WRONG_TRIP_INFO("Sai thông tin chuyến đi", "wrong_trip_info"),
  APP_ERROR("Lỗi ứng dụng", "app_error"),
  TIMEOUT("Hết thời gian đón khách", "timeout");

  const CancelReasonType(this.title, this.value);

  final String title;
  final String value;

  static CancelReasonType fromValue(String? value) {
    return CancelReasonType.values.firstWhere(
      (reason) => reason.value == value,
      orElse: () => CancelReasonType.APP_ERROR,
    );
  }
}
