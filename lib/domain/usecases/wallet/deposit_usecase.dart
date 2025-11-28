import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class DepositUsecase {
  final WalletRepository walletRepository;
  DepositUsecase({required this.walletRepository});
  Future<TransactionEntity> call(DepositBody body) {
    return walletRepository.deposit(body);
  }
}
