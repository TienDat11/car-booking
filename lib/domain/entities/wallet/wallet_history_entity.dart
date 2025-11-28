import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_history_entity.freezed.dart';

@freezed
class WalletHistoryEntity with _$WalletHistoryEntity {
  const factory WalletHistoryEntity({
    required String id,
    required int point,
    required WalletTransactionType type,
    required WalletTransactionEntity transactionId,
    required TripIdHistoryEntity tripId,
    required SubscriptionType subscriptionType,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _WalletHistoryEntity;
}
