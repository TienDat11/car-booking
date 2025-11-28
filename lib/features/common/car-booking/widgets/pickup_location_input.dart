import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PickupLocationInput extends StatelessWidget {
  const PickupLocationInput({
    super.key,
    required this.bloc,
  });

  final CarBookingBloc bloc;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        bloc.add(const CarBookingEvent.pickupLocation());
      },
      child: BlocSelector<CarBookingBloc, CarBookingState, LocationBody?>(
        selector: (CarBookingState state) {
          return state.pickupLocationBody;
        },
        builder: (BuildContext context, LocationBody? state) {
          return CustomTextField(
            validator: (v) => ValidateUtils.validateRequired(v, 'điểm đón'),
            hintText: 'Nhập điểm đón',
            suffixIcon: AppSvgs.locationIcSvg,
            enabled: false,
            controller: TextEditingController(text: state?.displayName ?? ''),
          );
        },
      ),
    );
  }
}
