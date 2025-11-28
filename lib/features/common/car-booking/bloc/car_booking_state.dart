part of 'car_booking_bloc.dart';

@freezed
class CarBookingState with _$CarBookingState implements BaseState {
  @Implements<BaseState>()
  const factory CarBookingState(
      {@Default(false) bool isLoading,
      @Default(false) bool isInitialLoading,
      @Default('') String errorMessage,
      @Default(VehicleType.FOUR_SEAT) VehicleType vehicleType,
      UserEntity? user,
      LocationBody? pickupLocationBody,
      LocationBody? dropOffLocationBody,
      DateTime? pickupTime,
      DateTime? returnDate,
      // Loại giá và % hoa hồng
      @Default(15) int percentValue,
      @Default(0) double customerPrice,
      @Default(TypePrice.PERCENT) TypePrice typePrice,
      @Default(0) double commissionPoint,
      // Số lượng ngày đi bên tour
      @Default(RentalDuration.halfDay) RentalDuration rentalDuration,
      //Trip Scope
      @Default(TripScope.INTRACITY) TripScope tripScope,
      //Tỉnh thành hiện tại
      String? currentProvince,
      String? tourProvinceSelected,
      @Default(false) bool isBookingSuccess}) = _CarBookingState;
}
