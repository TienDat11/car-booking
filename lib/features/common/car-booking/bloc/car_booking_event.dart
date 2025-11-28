part of 'car_booking_bloc.dart';

@freezed
class CarBookingEvent extends BaseEvent with _$CarBookingEvent {
  const factory CarBookingEvent.initial() = _Initial;
  const factory CarBookingEvent.changeVehicleType(VehicleType type) =
      _ChangeVehicleType;
  const factory CarBookingEvent.pickupLocation() = _PickupLocationEvent;
  const factory CarBookingEvent.dropOffLocation() = _DropOffLocationEvent;
  const factory CarBookingEvent.setPickupTime(DateTime time) = _SetPickupTime;

  // Thêm sự kiện thay đổi loại giá và % hoa hồng nếu cần
  const factory CarBookingEvent.selectTypePrice(TypePrice type) =
      _SelectTypePriceEvent;
  const factory CarBookingEvent.percentOnChange(int percent) =
      _PercentOnChangeEvent;
  const factory CarBookingEvent.customerPriceOnchange(String custommerPrice) =
      _CustomerPriceOnChange;
  const factory CarBookingEvent.commistionPriceOnchange(
      String commissionPrice) = _CommistionPriceOnchangeEvent;

  const factory CarBookingEvent.selectRentalDuration(
      RentalDuration rentalDuration) = _SelectRentalDurationEvent;

  //Chọn trip scope
  const factory CarBookingEvent.selectTripScope(TripScope tripScope) =
      _SelectTripScopeEvent;
  // Chọn tỉnh thành bên tour
  const factory CarBookingEvent.selectProvince(String currentProvince) =
      _SelectProvinceEvent;

  //Submit Booking
  const factory CarBookingEvent.submitInstant(String customerPhone) =
      _SubmitInstantEvent;
  const factory CarBookingEvent.submitAirport(
      String customerPhone, String commissionPriceController) = _SubmitAirport;

  const factory CarBookingEvent.submitTour(
      String customerPhone, String commissionPrice) = _SubmitTour;
}
