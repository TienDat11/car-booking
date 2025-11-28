import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:carbooking/core/di/di_setup.dart';

class TripUtils {
  static Future<void> cancelTrip({
    required String tripId,
    required CancelReasonType reasonType,
  }) async {
    try {
      final updateTripStatusUsecase = di.get<UpdateTripStatusUsecase>();
      await updateTripStatusUsecase(
        tripId: tripId,
        status: TripStatus.canceled,
        cancelReasonType: reasonType,
      );
    } catch (e) {
      ToastUtils.showError('Hủy chuyến thất bại: $e');
      rethrow; // Rethrow để caller có thể xử lý lỗi nếu cần
    }
  }
}
