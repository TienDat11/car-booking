import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class TransferUsecase {
  final WalletRepository walletRepository;
  TransferUsecase({required this.walletRepository});
  Future<TransactionEntity> call(TransferBody body) {
    return walletRepository.transfer(body);
  }
}   
