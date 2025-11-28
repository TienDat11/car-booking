import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_indicator.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/core/widgets/text/custom_search_suggest.dart';
import 'package:carbooking/core/widgets/time-picker/time_picker.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/rental_duration.dart';
import 'package:carbooking/domain/enums/trip_scope.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/car-booking/car_booking_mixin.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_button.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_location_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/phone_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/pickup_location_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/price_and_commission_section.dart';
import 'package:carbooking/features/common/car-booking/widgets/rental_duration_section.dart';
import 'package:carbooking/features/common/car-booking/widgets/ride_type_widget.dart';
import 'package:carbooking/features/common/car-booking/widgets/tour_location_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TourBookingForm extends StatefulWidget {
  final CarBookingBloc bloc;
  final TextEditingController provinceController;
  final TextEditingController timePickupController;
  final TextEditingController dateStartController;
  final TextEditingController returnDateController;
  final TextEditingController phoneController;
  final TextEditingController customerPriceController;
  final TextEditingController commissionController;

  const TourBookingForm(
      {super.key,
      required this.bloc,
      required this.provinceController,
      required this.timePickupController,
      required this.dateStartController,
      required this.returnDateController,
      required this.phoneController,
      required this.customerPriceController,
      required this.commissionController});

  @override
  State<TourBookingForm> createState() => _TourBookingFormState();
}

class _TourBookingFormState extends State<TourBookingForm>
    with CarBookingMixin {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: CustomCard(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: AppSizes.height.h12,
              children: [
                RideTypeWidget(bloc: widget.bloc),
                TourLocationSection(
                  provinceController: widget.provinceController,
                  bloc: widget.bloc,
                ),
                RentalDurationSection(
                  bloc: widget.bloc,
                  timePickupController: widget.timePickupController,
                  dateStartController: widget.dateStartController,
                  returnDateController: widget.returnDateController,
                ),
                PhoneInput(phoneController: widget.phoneController),
                PriceAndCommissionSection(
                  bloc: widget.bloc,
                  customerPriceController: widget.customerPriceController,
                  commissionPriceController: widget.commissionController,
                ),
                BookingButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      widget.bloc.add(CarBookingEvent.submitTour(
                          widget.phoneController.text,
                          widget.commissionController.text));
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
