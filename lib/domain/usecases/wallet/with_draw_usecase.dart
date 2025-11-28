import 'package:carbooking/data/request/wallet-point/with_draw_body.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class WithDrawUsecase {
  final WalletRepository walletRepository;

  WithDrawUsecase({required this.walletRepository});

  Future<TransactionEntity> call(WithDrawBody body) {
    return walletRepository.withDraw(body);
  }
} 
