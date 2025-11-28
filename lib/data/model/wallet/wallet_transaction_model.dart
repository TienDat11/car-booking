import 'package:carbooking/data/model/auth/user_model.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/domain/entities/wallet/wallet_transaction_entity.dart';
import 'package:carbooking/domain/enums/transaction_status.dart';
import 'package:carbooking/domain/enums/transaction_type.dart';

part 'wallet_transaction_model.g.dart';

@JsonSerializable()
class WalletTransactionModel {
  @JsonKey(name: '_id')
  final String id;
  final int point;
  final String type;
  final List<String> walletId;
  @JsonKey(name: 'transactionId')
  final TransactionModel transactionDetailModel;
  final DateTime createdAt;
  final DateTime updatedAt;
  @JsonKey(name: '__v')
  final int v;

  const WalletTransactionModel({
    required this.id,
    required this.point,
    required this.type,
    required this.walletId,
    required this.transactionDetailModel,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$WalletTransactionModelFromJson(json);
  Map<String, dynamic> toJson() => _$WalletTransactionModelToJson(this);
}

@JsonSerializable()
class TransactionModel {
  @JsonKey(name: '_id')
  final String id;
  final String code;
  final String type;
  final int point;
  final String status;

  final String? receiverName;
  final String? receiverAccountNumber;
  final String? receiverBankName;

  final DateTime timeRequested;

  final String userRequest;
  final UserModel userRequestData;

  final String? userAccept;
  final UserModel? userAcceptData;

  const TransactionModel({
    required this.id,
    required this.code,
    required this.type,
    required this.point,
    required this.status,
    this.receiverName,
    this.receiverAccountNumber,
    this.receiverBankName,
    required this.timeRequested,
    required this.userRequest,
    required this.userRequestData,
    this.userAccept,
    this.userAcceptData,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  TransactionType get typeEnum => TransactionType.fromValue(type);
  TransactionStatus get statusEnum => TransactionStatus.fromValue(status);

  TransactionEntity toEntity() => TransactionEntity(
        code: code,
        type: type,
        point: point,
        status: statusEnum,
        executionTime: timeRequested,
        requestTime: timeRequested,
        transferInfo:
            typeEnum == TransactionType.TRANSFER && userAcceptData != null
                ? TransferInfoEntity(
                    receiverName: userAcceptData!.fullName ?? '',
                    receiverAccountNumber: userAcceptData!.phone ?? '',
                  )
                : null,
        withdrawInfo: typeEnum == TransactionType.WITHDRAW &&
                receiverName != null &&
                receiverAccountNumber != null &&
                receiverBankName != null
            ? WithdrawInfoEntity(
                receiverName: receiverName!,
                accountNumber: receiverAccountNumber!,
                bankName: receiverBankName!,
              )
            : null,
        rideInfo: null,
      );
}
