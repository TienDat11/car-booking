import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class GetWalletInfoUsecase {
  final WalletRepository walletRepository;

  GetWalletInfoUsecase({required this.walletRepository});

  Future<WalletEntity> call() {
    return walletRepository.getWalletInfo();
  }
}
