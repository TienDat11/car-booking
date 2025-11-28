import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/core/widgets/time-picker/time_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

mixin CarBookingMixin {
  // ✅ THÊM METHOD NÀY
  DateTime toLocalDateTime(DateTime utcTime) {
    // Chuyển UTC → Local (+7h Việt Nam)
    return utcTime.toLocal();
  }

  void updateDateTimeControllers({
    required CarBookingState state,
    required TextEditingController dateStartController,
    required TextEditingController timeStartController,
    TextEditingController? returnDateController,
  }) {
    final pickup = state.pickupTime;
    final returnDate = state.returnDate;

    dateStartController.text = pickup != null
        ? DateFormat('dd/MM/yyyy').format(toLocalDateTime(pickup))
        : '';
    timeStartController.text = pickup != null
        ? DateFormat('HH:mm').format(toLocalDateTime(pickup))
        : '';
    returnDateController?.text = returnDate != null
        ? DateFormat('dd/MM/yyyy').format(toLocalDateTime(returnDate))
        : '';
  }

  Future<void> selectPickupDate(
    BuildContext context, {
    required CarBookingBloc bloc,
  }) async {
    final selectedDate = await TimePicker.showDatePickerDialog(context);
    if (selectedDate == null) return;

    final currentPickup = bloc.state.pickupTime ?? DateTime.now();
    final newPickup = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      currentPickup.hour,
      currentPickup.minute,
    );

    // ✅ CHUYỂN SANG LOCAL TRƯỚC KHI GỬI LÊN SERVER
    final localPickup = toLocalDateTime(newPickup);
    bloc.add(CarBookingEvent.setPickupTime(localPickup));
  }

  Future<void> selectPickupTime(
    BuildContext context, {
    required CarBookingBloc bloc,
  }) async {
    final selectedTime = await TimePicker.showTimePickerDialog(context);
    if (selectedTime == null) return;

    final currentPickup = bloc.state.pickupTime ?? DateTime.now();
    final newPickup = DateTime(
      currentPickup.year,
      currentPickup.month,
      currentPickup.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    // ✅ CHUYỂN SANG LOCAL TRƯỚC KHI GỬI LÊN SERVER
    final localPickup = toLocalDateTime(newPickup);

    bloc.add(CarBookingEvent.setPickupTime(localPickup));
  }
}
