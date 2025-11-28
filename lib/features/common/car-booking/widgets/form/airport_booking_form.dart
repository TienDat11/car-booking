import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/time-picker/time_picker.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/car-booking/car_booking_mixin.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_button.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_location_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/phone_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/price_and_commission_section.dart';
import 'package:carbooking/features/common/car-booking/widgets/ride_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AirportBookingForm extends StatefulWidget {
  final CarBookingBloc bloc;
  final TextEditingController phoneController;
  final TextEditingController dateStartController;
  final TextEditingController timePickupController;
  final TextEditingController customerPriceController;
  final TextEditingController commissionPriceController;

  const AirportBookingForm({
    super.key,
    required this.bloc,
    required this.phoneController,
    required this.dateStartController,
    required this.timePickupController,
    required this.customerPriceController,
    required this.commissionPriceController,
  });

  @override
  State<AirportBookingForm> createState() => _AirportBookingFormState();
}

class _AirportBookingFormState extends State<AirportBookingForm>
    with CarBookingMixin {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CarBookingBloc, CarBookingState>(
      bloc: widget.bloc,
      builder: (context, state) {
        //Cập nhật ngày giờ đón
        updateDateTimeControllers(
            state: state,
            dateStartController: widget.dateStartController,
            timeStartController: widget.timePickupController);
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
                    BookingLocationInput(bloc: widget.bloc),
                    _buildDateTimePickup(context),
                    PhoneInput(phoneController: widget.phoneController),
                    PriceAndCommissionSection(
                      bloc: widget.bloc,
                      customerPriceController: widget.customerPriceController,
                      commissionPriceController:
                          widget.commissionPriceController,
                    ),
                    BookingButton(
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          widget.bloc.add(CarBookingEvent.submitAirport(
                              widget.phoneController.text,
                              widget.commissionPriceController.text));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDateTimePickup(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: AppSizes.width.w12,
        children: [
          Expanded(
            child: InkWell(
              onTap: () => selectPickupDate(context, bloc: widget.bloc),
              child: BookingInput(
                controller: widget.dateStartController,
                icon: AppSvgs.calendarIcSvg,
                hintText: 'Ngày đi',
                textInputType: TextInputType.datetime,
                validator: (v) => ValidateUtils.validateRequired(v, 'ngày đi'),
                enabled: false,
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => selectPickupTime(context, bloc: widget.bloc),
              child: BookingInput(
                controller: widget.timePickupController,
                icon: AppSvgs.clockIcSvg,
                hintText: 'Thời gian đón',
                textInputType: TextInputType.datetime,
                validator: (v) =>
                    ValidateUtils.validateRequired(v, 'thời gian đón'),
                enabled: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
