import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_indicator.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_button.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_location_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/phone_input.dart';
import 'package:carbooking/features/common/car-booking/widgets/ride_type_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InstantBookingForm extends StatelessWidget {
  final CarBookingBloc bloc;
  final TextEditingController phoneController;
  InstantBookingForm(
      {super.key, required this.bloc, required this.phoneController});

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
                RideTypeWidget(bloc: bloc),
                BookingLocationInput(bloc: bloc),
                PhoneInput(phoneController: phoneController),
                BookingButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      bloc.add(
                          CarBookingEvent.submitInstant(phoneController.text));
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
