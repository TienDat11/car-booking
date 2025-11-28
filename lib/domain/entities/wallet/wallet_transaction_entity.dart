import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_transaction_entity.freezed.dart';

@freezed
class WalletTransactionEntity with _$WalletTransactionEntity {
  const factory WalletTransactionEntity({
    required String id,
    required String codeTrip,
    required String code,
    required String type,
    required int point,
    required String method,
    required String status,
    required String receiverName,
    required String receiverAccountNumber,
    required String receiverBankName,
    required DateTime timeRequested,
    required DateTime timePickup,
    required DateTime timeDropOff,
    required DateTime timeCompleted,
    required String userRequest,
    required String userAccept,
    required WalletUserEntity userRequestData,
    required WalletUserEntity userAcceptData,
    required String madeBy,
    required WalletUserEntity userMadeByData,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _WalletTransactionEntity;

  factory WalletTransactionEntity.empty() => WalletTransactionEntity(
        id: '',
        codeTrip: '',
        code: '',
        type: '',
        point: 0,
        method: '',
        status: '',
        receiverName: '',
        receiverAccountNumber: '',
        receiverBankName: '',
        timeRequested: DateTime.now(),
        timePickup: DateTime.now(),
        timeDropOff: DateTime.now(),
        timeCompleted: DateTime.now(),
        userRequest: '',
        userAccept: '',
        userRequestData: WalletUserEntity.empty(),
        userAcceptData: WalletUserEntity.empty(),
        madeBy: '',
        userMadeByData: WalletUserEntity.empty(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
}
