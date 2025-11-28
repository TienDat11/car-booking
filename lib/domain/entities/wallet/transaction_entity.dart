import 'package:carbooking/domain/enums/transaction_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_entity.freezed.dart';

/// =====================
/// ENTITY CHÍNH: Giao dịch
/// =====================
@freezed
class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    /// Mã giao dịch
    required String code,

    /// Loại giao dịch: deposit, withdraw, transfer, ride, ...
    required String type,

    /// Số điểm cộng hoặc trừ
    required int point,

    /// Trạng thái giao dịch: pending, completed, failed, ...
    required TransactionStatus status,

    /// Thời gian yêu cầu giao dịch (nếu có)
    DateTime? requestTime,

    /// Thời gian thực hiện giao dịch
    required DateTime executionTime,

    /// Thông tin chuyển điểm (nếu có)
    TransferInfoEntity? transferInfo,

    /// Thông tin rút điểm (nếu có)
    WithdrawInfoEntity? withdrawInfo,

    /// Thông tin đặt/chuyến đi (nếu có)
    RideInfoEntity? rideInfo,
  }) = _TransactionEntity;
}

/// =====================
/// ENTITY PHỤ: Chuyển điểm
/// =====================
@freezed
class TransferInfoEntity with _$TransferInfoEntity {
  const factory TransferInfoEntity({
    /// Tên người nhận điểm
    required String receiverName,

    /// Mã tài khoản hoặc số điện thoại người nhận
    required String receiverAccountNumber,
  }) = _TransferInfoEntity;
}

/// =====================
/// ENTITY PHỤ: Rút điểm
/// =====================
@freezed
class WithdrawInfoEntity with _$WithdrawInfoEntity {
  const factory WithdrawInfoEntity({
    /// Tên người nhận
    required String receiverName,
    /// Số tài khoản ngân hàng
    required String accountNumber,
    /// Tên ngân hàng
    required String bankName,
  }) = _WithdrawInfoEntity;
}

/// =====================
/// ENTITY PHỤ: Chuyến đi (Ride)
/// =====================
@freezed
class RideInfoEntity with _$RideInfoEntity {
  const factory RideInfoEntity({
    /// Thời gian đón
    required DateTime pickupTime,

    /// Thời gian trả
    required DateTime dropoffTime,

    /// Vị trí đón khách
    required String pickupLocation,

    /// Vị trí trả khách
    required String dropoffLocation,
  }) = _RideInfoEntity;
}
