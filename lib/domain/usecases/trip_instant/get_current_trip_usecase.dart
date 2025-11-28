import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';

class GetCurrentTripUsecase {
  final TripRepository tripRepository;

  GetCurrentTripUsecase(this.tripRepository);

  Future<SocketCurrentTripEntity> call() async {
    return await tripRepository.getCurrentTrip();
  }
}
