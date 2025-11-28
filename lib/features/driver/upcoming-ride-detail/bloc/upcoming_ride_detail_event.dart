part of 'upcoming_ride_detail_bloc.dart';

@freezed
class UpcomingRideDetailEvent extends BaseEvent with _$UpcomingRideDetailEvent {
  const factory UpcomingRideDetailEvent.initial(String id) = InitialEvent;

  /// Sự kiện gọi điện hoặc liên hệ với khách hàng
  const factory UpcomingRideDetailEvent.contactCustomer() =
      ContactCustomerEvent;

  /// Sự kiện huỷ cuốc hiện tại
  const factory UpcomingRideDetailEvent.cancelTrip() = CancelTripEvent;

  /// Sự kiện tài xế đã đến nơi
  const factory UpcomingRideDetailEvent.arrived() = ArrivedEvent;
}
