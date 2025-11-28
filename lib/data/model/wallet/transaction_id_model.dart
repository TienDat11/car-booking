import 'package:carbooking/data/model/wallet/wallet_user_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';

part 'transaction_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TransactionIdModel implements BaseModel<WalletTransactionEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(defaultValue: '')
  final String? codeTrip;

  @JsonKey(defaultValue: '')
  final String? code;

  @JsonKey(defaultValue: '')
  final String? type;

  @JsonKey(defaultValue: 0)
  final int? point;

  @JsonKey(defaultValue: '')
  final String? method;

  @JsonKey(defaultValue: '')
  final String? status;

  @JsonKey(defaultValue: '')
  final String? receiverName;

  @JsonKey(defaultValue: '')
  final String? receiverAccountNumber;

  @JsonKey(defaultValue: '')
  final String? receiverBankName;

  final DateTime? timeRequested;
  final DateTime? timePickUp;
  final DateTime? timeDropOff;
  final DateTime? timeCompleted;

  @JsonKey(defaultValue: '')
  final String? userRequest;

  @JsonKey(defaultValue: '')
  final String? userAccept;

  @JsonKey(name: 'userRequestData')
  final WalletUserModel? userRequestData;

  @JsonKey(name: 'userAcceptData')
  final WalletUserModel? userAcceptData;

  @JsonKey(defaultValue: '')
  final String? madeBy;

  @JsonKey(name: 'userMadeByData')
  final WalletUserModel? userMadeByData;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  const TransactionIdModel({
    this.id,
    this.codeTrip,
    this.code,
    this.type,
    this.point,
    this.method,
    this.status,
    this.receiverName,
    this.receiverAccountNumber,
    this.receiverBankName,
    this.timeRequested,
    this.timePickUp,
    this.timeDropOff,
    this.timeCompleted,
    this.userRequest,
    this.userAccept,
    this.userRequestData,
    this.userAcceptData,
    this.madeBy,
    this.userMadeByData,
    this.createdAt,
    this.updatedAt,
  });

  factory TransactionIdModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionIdModelToJson(this);

  @override
  WalletTransactionEntity toEntity() => WalletTransactionEntity(
        id: id ?? '',
        codeTrip: codeTrip ?? '',
        code: code ?? '',
        status: status ?? '',
        timePickup: timePickUp ?? DateTime.now(),
        timeRequested: timeRequested ?? DateTime.now(),
        timeDropOff: timeDropOff ?? DateTime.now(),
        timeCompleted: timeCompleted ?? DateTime.now(),
        userRequest: userRequest ?? '',
        userRequestData: userRequestData?.toEntity() ??
            const WalletUserEntity(
                userId: '',
                fullName: '',
                phone: '',
                licensePlate: '',
                vehicleBrand: ''),
        userAccept: userAccept ?? '',
        userAcceptData: userAcceptData?.toEntity() ??
            const WalletUserEntity(
                userId: '',
                fullName: '',
                phone: '',
                licensePlate: '',
                vehicleBrand: ''),
        type: type ?? '',
        point: point ?? 0,
        method: method ?? '',
        receiverName: receiverName ?? '',
        receiverAccountNumber: receiverAccountNumber ?? '',
        receiverBankName: receiverBankName ?? '',
        madeBy: madeBy ?? '',
        userMadeByData: userMadeByData?.toEntity() ??
            const WalletUserEntity(
                userId: '',
                fullName: '',
                phone: '',
                licensePlate: '',
                vehicleBrand: ''),
        createdAt: createdAt ?? DateTime.now(),
        updatedAt: updatedAt ?? DateTime.now(),
      );
}
