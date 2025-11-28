// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:carbooking/data/model/wallet/wallet_history_detail_model.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';

class GetWalletHistoryDetailUsecase {
  WalletRepository repo;
  GetWalletHistoryDetailUsecase(this.repo);
  Future<WalletHistoryEntity> call(String id) {
    return repo.getWalletHistoryDetail(id);
  }
}
