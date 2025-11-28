import 'package:carbooking/data/model/booking-acitvity-history/trip_id_history_model.dart';
import 'package:carbooking/data/model/wallet/transaction_id_model.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_activity_history_model.g.dart';

@JsonSerializable()
class BookingActivityHistoryModel
    implements BaseModel<BookingActivityHistoryEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;
  @JsonKey(defaultValue: 0)
  final int? point;
  @JsonKey(defaultValue: '')
  final String? type;
  @JsonKey(defaultValue: [])
  final List<String>? walletId;

  @JsonKey(name: 'transactionId')
  final TransactionIdModel? transactionId;
  final TripIdHistoryModel? tripId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  BookingActivityHistoryModel({
    this.id,
    this.point,
    this.type,
    this.walletId,
    this.transactionId,
    this.tripId,
    this.createdAt,
    this.updatedAt,
  });

  factory BookingActivityHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$BookingActivityHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookingActivityHistoryModelToJson(this);

  WalletTransactionType get typeEnum => WalletTransactionType.fromValue(type);

  @override
  BookingActivityHistoryEntity toEntity() {
    return BookingActivityHistoryEntity(
      id: id ?? '',
      point: point ?? 0,
      type: typeEnum,
      walletId: walletId ?? [],
      transactionId:
          transactionId?.toEntity() ?? WalletTransactionEntity.empty(),
      tripId: tripId?.toEntity() ?? TripIdHistoryEntity.empty(),
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}
