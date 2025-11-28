import '../../repositories/trip_socket_repository.dart';

class ShowTripDepositUsecase {
  final TripSocketRepository repo;
  ShowTripDepositUsecase(this.repo);

  /// Phân trang danh sách trip deposit đang chờ
  Future<void> call({required int limit, required int offset}) {
    return repo.showTripDeposit(limit, offset);
  }
}
