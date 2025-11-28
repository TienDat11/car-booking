part of 'cancel_trip_screen.dart';

enum DriverCancelReason {
  customerCancelled,
  cannotContactCustomer,
  driverEmergency,
  appError,
}

extension DriverCancelReasonExtension on DriverCancelReason {
  String get description {
    switch (this) {
      case DriverCancelReason.customerCancelled:
        return 'Khách huỷ chuyến';
      case DriverCancelReason.cannotContactCustomer:
        return 'Không thể liên lạc với khách';
      case DriverCancelReason.driverEmergency:
        return 'Lý do khẩn cấp từ tài xế';
      case DriverCancelReason.appError:
        return 'Lỗi ứng dụng';
    }
  }
}

mixin CancelTripScreenMixin {
  void onConfirmCancelTrip(); // Xác nhận huỷ cuốc
  void onKeepTrip(); // Giữ cuốc, không
}
