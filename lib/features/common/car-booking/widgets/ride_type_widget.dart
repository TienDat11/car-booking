import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/radio/radio_title.dart';

class RideTypeWidget extends StatelessWidget {
  final CarBookingBloc bloc;
  final List<VehicleType> items = VehicleType.values.toList();

  RideTypeWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CarBookingBloc, CarBookingState, VehicleType>(
      selector: (state) => state.vehicleType,
      builder: (context, selectedVehicleType) {
        return Row(
          children: [
            SvgPicture.asset(
              AppSvgs.carIcSvg,
              width: AppSizes.square.r20,
              height: AppSizes.square.r20,
            ),
            SizedBox(width: AppSizes.width.w8),
            Expanded(
              child: Row(
                children: [
                  for (int i = 0; i < items.length; i++) ...[
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          context
                              .read<CarBookingBloc>()
                              .add(CarBookingEvent.changeVehicleType(items[i]));
                        },
                        child: RadioTitle(
                          title: items[i].title,
                          isSelected: selectedVehicleType == items[i],
                          textStyle: selectedVehicleType == items[i]
                              ? AppStyle.body15RegularSecondary
                                  .copyWith(color: AppColor.textPrimary)
                              : AppStyle.body15RegularSecondary,
                        ),
                      ),
                    ),
                    if (i != items.length - 1)
                      SizedBox(width: AppSizes.width.w8),
                  ]
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
