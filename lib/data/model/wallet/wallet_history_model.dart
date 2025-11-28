import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/data/model/booking-acitvity-history/trip_id_history_model.dart';
import 'package:carbooking/data/model/wallet/transaction_id_model.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';

part 'wallet_history_model.g.dart';

@JsonSerializable()
class WalletHistoryModel implements BaseModel<WalletHistoryEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(defaultValue: 0)
  final int? point;

  @JsonKey(defaultValue: '')
  final String? type;

  @JsonKey(name: 'transactionId')
  final TransactionIdModel? transactionId;

  @JsonKey(name: 'tripId')
  final TripIdHistoryModel? tripId;

  @JsonKey(
    name: 'subscriptionType',
    fromJson: _subscriptionTypeFromJson,
    toJson: _subscriptionTypeToJson,
  )
  final SubscriptionType? subscriptionType;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const WalletHistoryModel({
    this.id,
    this.point,
    this.type,
    this.transactionId,
    this.tripId,
    this.subscriptionType,
    this.createdAt,
    this.updatedAt,
  });

  factory WalletHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$WalletHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletHistoryModelToJson(this);

  WalletTransactionType get typeEnum => WalletTransactionType.fromValue(type);

  @override
  WalletHistoryEntity toEntity() => WalletHistoryEntity(
        id: id ?? '',
        point: point ?? 0,
        type: typeEnum,
        transactionId:
            transactionId?.toEntity() ?? WalletTransactionEntity.empty(),
        tripId: tripId?.toEntity() ?? TripIdHistoryEntity.empty(),
        subscriptionType:
            subscriptionType ?? SubscriptionType.daily_subscription,
        createdAt: createdAt ?? DateTime.now(),
        updatedAt: updatedAt ?? DateTime.now(),
      );

  // --- Custom JSON converter helpers ---
  static SubscriptionType? _subscriptionTypeFromJson(String? value) {
    if (value == null) return null;
    return SubscriptionType.fromValue(value);
  }

  static String? _subscriptionTypeToJson(SubscriptionType? type) {
    return type?.toValue();
  }
}
