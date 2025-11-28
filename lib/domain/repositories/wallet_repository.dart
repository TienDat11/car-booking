import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/data/model/wallet/wallet_history_detail_model.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/data/request/wallet-point/with_draw_body.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';

abstract class WalletRepository {
  Future<WalletEntity> getWalletInfo();
  Future<TransactionEntity> transfer(TransferBody body);
  Future<TransactionEntity> deposit(DepositBody body);
  Future<TransactionEntity> withDraw(WithDrawBody body);
  Future<List<WalletHistoryEntity>> getWalletHistory({
    required int limit,
    required int offset,
  });
  Future<WalletHistoryEntity> getWalletHistoryDetail(String id);
}
