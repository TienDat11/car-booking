import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';

class GetTripDetailUsecase {
  final TripRepository _tripRepository;

  GetTripDetailUsecase(this._tripRepository);

  Future<TripDetailEntity?> call(String id) {
    return _tripRepository.getTripDetail(id);
  }
}
