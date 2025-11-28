import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_activity_history_entity.freezed.dart';

@freezed
class BookingActivityHistoryEntity with _$BookingActivityHistoryEntity {
  const factory BookingActivityHistoryEntity({
    required String id,
    required int point,
    required WalletTransactionType type,
    required List<String> walletId,
    required WalletTransactionEntity transactionId,
    required TripIdHistoryEntity tripId,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? displayStatus,
  }) = _BookingActivityHistoryEntity;
}
