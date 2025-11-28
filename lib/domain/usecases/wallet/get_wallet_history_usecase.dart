import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class GetWalletHistoryUsecase {
  final WalletRepository _walletRepository;

  GetWalletHistoryUsecase({required WalletRepository walletHistoryRepository})
      : _walletRepository = walletHistoryRepository;

  Future<List<WalletHistoryEntity>> call({
    required int limit,
    required int offset,
  }) {
    return _walletRepository.getWalletHistory(
      limit: limit,
      offset: offset,
    );
  }
}
