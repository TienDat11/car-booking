import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/core/utils/vn_address_parser.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/data/request/booking/booking_airport_body.dart';
import 'package:carbooking/data/request/booking/booking_instant_body.dart';
import 'package:carbooking/data/request/booking/booking_tour_body.dart';
import 'package:carbooking/data/request/location/coordinates_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/rental_duration.dart';
import 'package:carbooking/domain/enums/trip_scope.dart';
import 'package:carbooking/domain/enums/type_price.dart';
import 'package:carbooking/domain/usecases/map4d/fetch_geo_code_usecase.dart';
import 'package:carbooking/domain/usecases/map4d/fetch_suggestion_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/booking_tour_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/car_booking_airport_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/car_booking_now_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_user_location_usecase.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_booking_event.dart';
part 'car_booking_state.dart';
part 'car_booking_bloc.freezed.dart';

class CarBookingBloc extends BaseBloc<CarBookingEvent, CarBookingState> {
  final AppRouter router;
  final GetAccountProfileUsecase getAccountProfileUsecase;
  final FetchSuggestionUsecase fetchSuggestionUsecase;
  final FetchGeoCodeUsecase fetchGeoCodeUsecase;

  final CarBookingInstantUsecase carBookingNowUsecase;
  final CarBookingAirportUsecase carBookingAirportUsecase;
  final CarBookingTourUsecase bookingTourUsecase;
  final UpdateUserLocationUsecase updateUserLocationUsecase;

  CarBookingBloc(
      this.getAccountProfileUsecase,
      this.fetchSuggestionUsecase,
      this.router,
      this.fetchGeoCodeUsecase,
      this.carBookingNowUsecase,
      this.carBookingAirportUsecase,
      this.bookingTourUsecase,
      this.updateUserLocationUsecase)
      : super(const CarBookingState()) {
    on<_Initial>(_onInitial);
    on<_ChangeVehicleType>(_onChangeVehicleType);
    on<_PickupLocationEvent>(_onPickUpLocation);
    on<_DropOffLocationEvent>(_onDropOffLocation);
    on<_SelectTripScopeEvent>(_onSelectTripScope);
    on<_SetPickupTime>(_onSetPickupTime);
    on<_SelectTypePriceEvent>(_onSelectTypePrice);
    on<_PercentOnChangeEvent>(_onPercentOnChange);
    on<_CustomerPriceOnChange>(_onCustomerPriceOnchange);
    on<_CommistionPriceOnchangeEvent>(_onCommistionPriceOnchange);
    on<_SelectRentalDurationEvent>(_onSelectRentalDurationEvent);
    on<_SelectProvinceEvent>(_onSelectProvince);
    on<_SubmitInstantEvent>(_onSubmitTripInstant);
    on<_SubmitAirport>(_onSubmitAirport);
    on<_SubmitTour>(_onSubmitTour);
  }

  Future<void> _onInitial(_Initial event, Emitter<CarBookingState> emit) async {
    try {
      // Chạy song song để tối ưu thời gian
      final results = await Future.wait([
        getAccountProfileUsecase(),
        fetchGeoCodeUsecase(),
      ]);

      final user = results[0] as UserEntity?;
      final placeResult = results[1] as PlaceResult;

      final province = placeResult.address != null
          ? parseVietnameseAddress(placeResult.address!).province
          : null;
      if (placeResult.location?.lat != null &&
          placeResult.location?.lng != null &&
          province != null) {
        await updateUserLocationUsecase.call(
            placeResult.location!.lat!, placeResult.location!.lng!, province);
      }
      emit(state.copyWith(
          user: user,
          currentProvince: province ?? 'N/A',
          tourProvinceSelected: province ?? 'N/A'));
    } catch (e, s) {
      // log hoặc xử lý error
      print('Error in _onInitial: $e');
    }
  }

  //Chọn loại xe
  void _onChangeVehicleType(
      _ChangeVehicleType event, Emitter<CarBookingState> emit) {
    print('[CarBookingBloc]: Chọn loại xe ${event.type}');
    emit(state.copyWith(vehicleType: event.type));
  }

  //Chọn địa điểm đón
  Future<void> _onPickUpLocation(
      _PickupLocationEvent event, Emitter<CarBookingState> emit) async {
    final locationBody = await router.push<LocationBody>(MapRoute());

    if (locationBody != null) {
      final dropOff = state.dropOffLocationBody;

      if (dropOff != null) {
        // Người dùng đã có điểm trả → kiểm tra trùng
        _isSameLocation(
          locationBody,
          dropOff,
          emit,
          isPickupSelectedLater: true,
        );
      } else {
        // Nếu chưa có điểm trả → cập nhật bình thường
        emit(state.copyWith(pickupLocationBody: locationBody));
      }
    }
  }

  //Chọn địa điểm trả
  Future<void> _onDropOffLocation(
      _DropOffLocationEvent event, Emitter<CarBookingState> emit) async {
    final locationBody = await router.push<LocationBody>(MapRoute());

    if (locationBody != null) {
      final pickup = state.pickupLocationBody;

      if (pickup != null) {
        // Người dùng đã có điểm đón → kiểm tra trùng
        _isSameLocation(
          pickup,
          locationBody,
          emit,
          isPickupSelectedLater: false,
        );
      } else {
        // Nếu chưa có điểm đón → cập nhật bình thường
        emit(state.copyWith(dropOffLocationBody: locationBody));
      }
    }
  }

  //Chon trip Scope
  void _onSelectTripScope(
      _SelectTripScopeEvent event, Emitter<CarBookingState> emit) {
    final tripScope = event.tripScope;

    emit(state.copyWith(
      tripScope: tripScope,
      tourProvinceSelected:
          tripScope == TripScope.INTRACITY ? state.currentProvince : '',
    ));
  }

  //Chọn thời gian đón
  void _onSetPickupTime(_SetPickupTime event, Emitter<CarBookingState> emit) {
    print(
        '[CarBookingBloc]: Chọn thời gian đón ${event.time.toIso8601String()}');

    // Tính ngày về mặc định dựa trên rentalDuration hiện tại
    DateTime? returnDate;
    returnDate = event.time.add(Duration(days: state.rentalDuration.value));

    emit(state.copyWith(
      pickupTime: event.time,
      returnDate: returnDate,
    ));
  }

  //Chọn loại giá và % hoa hồng
  void _onSelectTypePrice(
      _SelectTypePriceEvent event, Emitter<CarBookingState> emit) {
    print('[CarBookingBloc]: Chọn loại giá ${event.type}');
    _updateCommission(
      emit,
      typePrice: event.type,
    );
  }

  // Thay đổi % hoa hồng
  void _onPercentOnChange(
      _PercentOnChangeEvent event, Emitter<CarBookingState> emit) {
    print('[CarBookingBloc]: Thay đổi % hoa hồng ${event.percent}');
    _updateCommission(
      emit,
      percent: event.percent,
    );
  }

  // Thay đổi giá thu khách
  void _onCustomerPriceOnchange(
      _CustomerPriceOnChange event, Emitter<CarBookingState> emit) {
    final price = double.tryParse(event.custommerPrice) ?? 0;
    print('[CarBookingBloc]: Thay đổi giá thu khách $price');
    _updateCommission(
      emit,
      customerPrice: price,
    );
  }

  // Thay đổi giá hoa hồng (nếu loại giá là tiền)
  void _onCommistionPriceOnchange(
      _CommistionPriceOnchangeEvent event, Emitter<CarBookingState> emit) {
    final commissionPrice = double.tryParse(event.commissionPrice) ?? 0;
    print('[CarBookingBloc]: Thay đổi giá hoa hồng $commissionPrice');
    emit(state.copyWith(commissionPoint: commissionPrice / 1000));
  }

  // Chọn sô ngày thuê
  void _onSelectRentalDurationEvent(
      _SelectRentalDurationEvent event, Emitter<CarBookingState> emit) {
    final rentalDuration = event.rentalDuration;
    print('[CarBookingBloc]: Thay đổi rental duration $rentalDuration');

    DateTime? returnDate;
    if (state.pickupTime != null) {
      returnDate = state.pickupTime!.add(Duration(days: rentalDuration.value));
    }

    emit(state.copyWith(
      rentalDuration: rentalDuration,
      returnDate: returnDate,
    ));
  }

  // Chọn tỉnh thành hiện tại (book tour)
  void _onSelectProvince(
      _SelectProvinceEvent event, Emitter<CarBookingState> emit) {
    final province = event.currentProvince;
    print('[CarBookingBloc]: Tỉnh thành đã chọn (tour) $province');
    emit(state.copyWith(tourProvinceSelected: province));
  }

  // Đặt cuốc đi ngay
  Future<void> _onSubmitTripInstant(
    _SubmitInstantEvent event,
    Emitter<CarBookingState> emit,
  ) async {
    try {
      // Bắt đầu loading
      emit(state.copyWith(isLoading: true, errorMessage: ''));

      // Validate input
      if (state.pickupLocationBody == null) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng chọn điểm đón',
        ));
        return;
      }
      if (state.dropOffLocationBody == null) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng chọn điểm trả',
        ));
        return;
      }
      if (event.customerPhone.isEmpty) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng nhập số điện thoại',
        ));
        return;
      }

      // Tạo body gọi API
      final body = BookingInstantBody(
        vehicleType: state.vehicleType.value,
        pickupLocation: state.pickupLocationBody!,
        dropoffLocation: state.dropOffLocationBody!,
        phone: event.customerPhone,
      );

      // Gọi usecase
      final result = await carBookingNowUsecase(body);

      // Nếu có tripId thì điều hướng
      if (result.id != null && result.id!.isNotEmpty) {
        emit(state.copyWith(
            isLoading: false,
            isBookingSuccess: true,
            pickupLocationBody: null,
            dropOffLocationBody: null));

        emit(state.copyWith(isBookingSuccess: false));
        await router.push(DriverFindingRoute(tripId: result.id!));
      } else {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Không thể tạo chuyến đi. Vui lòng thử lại.',
        ));
      }
    } on AppException catch (err) {
      ToastUtils.showError(err.message);
      emit(state.copyWith(
        isLoading: false,
        errorMessage: err.message,
      ));
    } catch (err) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Có lỗi xảy ra. Vui lòng thử lại sau.',
      ));
    } finally {
      // Reset error message sau một vòng lặp UI (tránh toast/alert lặp lại)
      emit(state.copyWith(errorMessage: ''));
    }
  }

  // Đặt cuốc sân bay
  Future<void> _onSubmitAirport(
    _SubmitAirport event,
    Emitter<CarBookingState> emit,
  ) async {
    try {
      // Bắt đầu loading
      emit(state.copyWith(isLoading: true, errorMessage: ''));

      // Validate input
      if (state.pickupTime == null) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng chọn thời gian đón',
        ));
        return;
      }
      if (state.pickupLocationBody == null) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng chọn điểm đón',
        ));
        return;
      }
      if (state.dropOffLocationBody == null) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng chọn điểm trả',
        ));
        return;
      }
      if (event.customerPhone.isEmpty) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Vui lòng nhập số điện thoại',
        ));
        return;
      }

      final type = state.typePrice;

      // Tạo body gọi API
      final body = BookingAirportBody(
        vehicleType: state.vehicleType.value,
        phone: event.customerPhone,
        typePrice: type.value,
        customerPrice: state.customerPrice.toInt(),
        rosePrice: type == TypePrice.PERCENT
            ? state.percentValue
            : int.tryParse(event.commissionPriceController) ?? 0,
        dateStart: state.pickupTime!,
        timePickUp: state.pickupTime!,
        pickupLocation: state.pickupLocationBody!,
        dropoffLocation: state.dropOffLocationBody!,
      );

      // Gọi usecase
      final result = await carBookingAirportUsecase(body);

      if (result.id != null &&
          result.id!.isNotEmpty &&
          state.errorMessage.isNullOrEmpty) {
        emit(state.copyWith(
            isLoading: false,
            pickupLocationBody: null,
            dropOffLocationBody: null,
            isBookingSuccess: true,
            pickupTime: null,
            commissionPoint: 0));

        emit(state.copyWith(isBookingSuccess: false));
        await router.push(RideBookedDepositRoute(tripId: result.id!));
      } else {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Không thể đặt cuốc sân bay. Vui lòng thử lại.',
        ));
      }
    } on AppException catch (err) {
      ToastUtils.showError(err.message);
      emit(state.copyWith(isLoading: false, errorMessage: err.message));
    } catch (err) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Có lỗi xảy ra. Vui lòng thử lại sau.',
      ));
    } finally {
      // Reset errorMessage sau khi UI đã hiển thị
      emit(state.copyWith(errorMessage: ''));
    }
  }

  // Cuốc tour
  Future<void> _onSubmitTour(
    _SubmitTour event,
    Emitter<CarBookingState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      // Validate dữ liệu cần thiết
      if (state.pickupLocationBody == null ||
          state.pickupTime == null ||
          state.returnDate == null) {
        emit(state.copyWith(
          errorMessage: 'Vui lòng nhập đầy đủ thông tin cuốc tour',
          isLoading: false,
        ));
        emit(state.copyWith(errorMessage: '')); // clear error sau khi hiển thị
        return;
      }

      final type = state.typePrice;

      final body = BookingTourBody(
        vehicleType: state.vehicleType.value,
        pickupLocation: state.pickupLocationBody!,
        dropoffLocation: LocationBody(
          coordinatesBody: CoordinatesBody(lat: 0, lng: 0),
          displayName: '',
          name: state.tripScope.title,
          houseNumber: '',
          extra: '',
          district: '',
          ward: '',
          province: state.tourProvinceSelected ?? '',
          street: '',
        ),
        typeTour: state.tripScope.value,
        phone: event.customerPhone,
        dateStart: state.pickupTime!,
        dateEnd: state.returnDate!,
        timePickUp: state.pickupTime!,
        duration: state.rentalDuration.value,
        typePrice: type.value,
        customerPrice: state.customerPrice.toInt(),
        rosePrice: type == TypePrice.PERCENT
            ? state.percentValue
            : int.tryParse(event.commissionPrice) ?? 0,
      );

      final result = await bookingTourUsecase(body);

      if (result.id != null &&
          result.id!.isNotEmpty &&
          state.errorMessage.isNullOrEmpty) {
        // Reset lại state sau khi submit thành công
        emit(state.copyWith(
            isLoading: false,
            customerPrice: 0,
            commissionPoint: 0,
            pickupLocationBody: null,
            dropOffLocationBody: null,
            pickupTime: null,
            returnDate: null,
            isBookingSuccess: true,
            tourProvinceSelected: state.currentProvince,
            currentProvince: state.currentProvince,
            vehicleType: VehicleType.FOUR_SEAT,
            rentalDuration: RentalDuration.halfDay,
            percentValue: 15,
            typePrice: TypePrice.PERCENT,
            tripScope: TripScope.INTRACITY));

        emit(state.copyWith(isLoading: false, isBookingSuccess: false));

        await router.push(RideBookedDepositRoute(tripId: result.id!));
        return;
      }
    } on AppException catch (err) {
      ToastUtils.showError(err.message);
      emit(state.copyWith(errorMessage: err.message, isLoading: false));
    }
  }
}

extension CarBookingBlocExtension on CarBookingBloc {
  // Cập nhật hoa hồng dựa trên các thay đổi về giá thu khách, loại giá và % hoa hồng
  void _updateCommission(
    Emitter<CarBookingState> emit, {
    double? customerPrice,
    TypePrice? typePrice,
    int? percent,
  }) {
    final updatedState = state.copyWith(
      customerPrice: customerPrice ?? state.customerPrice,
      typePrice: typePrice ?? state.typePrice,
      percentValue: percent ?? state.percentValue,
    );

    final commission = _calculateCommissionPoint(
      customerPrice: updatedState.customerPrice,
      typePrice: updatedState.typePrice,
      percent: updatedState.percentValue,
    );

    emit(updatedState.copyWith(commissionPoint: commission));
  }

  // Hàm tính toán hoa hồng dựa trên giá thu khách, loại giá và % hoa hồng
  double _calculateCommissionPoint({
    required double customerPrice,
    required TypePrice typePrice,
    required int percent,
  }) {
    if (customerPrice <= 0) return 0;

    final commissionAmount = typePrice == TypePrice.PERCENT
        ? customerPrice * percent / 100
        : percent.toDouble();

    return commissionAmount / 1000;
  }

  void _isSameLocation(
    LocationBody a,
    LocationBody b,
    Emitter<CarBookingState> emit, {
    required bool isPickupSelectedLater,
  }) {
    // Nếu hai vị trí có cùng tham chiếu (chưa đổi)
    if (identical(a, b)) return;

    final aCoord = a.coordinatesBody;
    final bCoord = b.coordinatesBody;

    // Nếu thiếu toạ độ → bỏ qua
    if (aCoord.lat == 0 ||
        aCoord.lng == 0 ||
        bCoord.lat == 0 ||
        bCoord.lng == 0) {
      return;
    }

    // So sánh độ chính xác trong phạm vi 0.0001 độ (~10m)
    final sameLat = (aCoord.lat - bCoord.lat).abs() < 0.0001;
    final sameLng = (aCoord.lng - bCoord.lng).abs() < 0.0001;

    if (sameLat && sameLng) {
      ToastUtils.showError('Điểm đón và điểm trả không được trùng nhau');

      if (isPickupSelectedLater) {
        // Nếu chọn điểm đón sau → clear điểm đón
        emit(state.copyWith(pickupLocationBody: null));
      } else {
        // Nếu chọn điểm trả sau → clear điểm trả
        emit(state.copyWith(dropOffLocationBody: null));
      }

      // Dừng lại, tránh xử lý tiếp các event chưa hoàn tất
      return;
    }

    // Nếu khác nhau thì cập nhật vị trí chọn mới
    if (isPickupSelectedLater) {
      emit(state.copyWith(pickupLocationBody: a));
    } else {
      emit(state.copyWith(dropOffLocationBody: b));
    }
  }
}
