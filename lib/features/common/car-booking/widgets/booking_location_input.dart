import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_indicator.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/car-booking/widgets/pickup_location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingLocationInput extends StatelessWidget {
  final CarBookingBloc bloc;
  const BookingLocationInput({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: AppSizes.width.w8,
        children: [
          PickupDropoffIndicator(),
          Expanded(
              child: Column(
            spacing: AppSizes.height.h12,
            children: [
              PickupLocationInput(
                bloc: bloc,
              ),
              InkWell(
                onTap: () {
                  bloc.add(const CarBookingEvent.dropOffLocation());
                },
                child: BlocSelector<CarBookingBloc, CarBookingState,
                    LocationBody?>(
                  selector: (CarBookingState state) {
                    return state.dropOffLocationBody;
                  },
                  builder: (BuildContext context, LocationBody? state) {
                    return CustomTextField(
                      validator: (v) =>
                          ValidateUtils.validateRequired(v, 'điểm đến'),
                      hintText: 'Nhập điểm đến',
                      suffixIcon: AppSvgs.mapIcSvg,
                      enabled: false,
                      controller:
                          TextEditingController(text: state?.displayName ?? ''),
                    );
                  },
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }
}
