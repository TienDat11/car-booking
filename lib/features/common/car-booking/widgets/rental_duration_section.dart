import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/features/common/car-booking/car_booking_mixin.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_input.dart';
import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/core/widgets/time-picker/time_picker.dart';
import 'package:carbooking/domain/enums/rental_duration.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RentalDurationSection extends StatefulWidget {
  final CarBookingBloc bloc;
  final TextEditingController timePickupController;
  final TextEditingController dateStartController;
  final TextEditingController returnDateController;
  const RentalDurationSection({
    super.key,
    required this.bloc,
    required this.timePickupController,
    required this.dateStartController,
    required this.returnDateController,
  });

  @override
  State<RentalDurationSection> createState() => _RentalDurationSectionState();
}

class _RentalDurationSectionState extends State<RentalDurationSection>
    with CarBookingMixin {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CarBookingBloc, CarBookingState>(
      builder: (context, state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          updateDateTimeControllers(
            state: state,
            dateStartController: widget.dateStartController,
            timeStartController: widget.timePickupController,
            returnDateController: widget.returnDateController,
          );
        });

        return Column(
          spacing: AppSizes.height.h12,
          children: [
            Row(
              spacing: AppSizes.width.w12,
              children: [
                Expanded(
                  child: Row(
                    spacing: AppSizes.width.w8,
                    children: [
                      CustomIcon(path: AppSvgs.discoveryIcSvg),
                      Expanded(
                        child: CustomDropdown<RentalDuration>(
                          value: state.rentalDuration,
                          items: RentalDuration.values.toList(),
                          itemLabelBuilder: (item) => item.title,
                          onChanged: (value) {
                            if (value != null) {
                              widget.bloc.add(
                                  CarBookingEvent.selectRentalDuration(value));
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => selectPickupTime(context, bloc: widget.bloc),
                    child: Row(
                      spacing: AppSizes.width.w8,
                      children: [
                        CustomIcon(path: AppSvgs.clockIcSvg),
                        Expanded(
                          child: CustomTextField(
                            controller: widget.timePickupController,
                            enabled: false,
                            hintText: 'Thời gian đón',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  flex: 157,
                  child: InkWell(
                    onTap: () => selectPickupDate(context, bloc: widget.bloc),
                    child: BookingInput(
                      icon: AppSvgs.calendarIcSvg,
                      controller: widget.dateStartController,
                      enabled: false,
                      hintText: 'Ngày đi',
                    ),
                  ),
                ),
                if (state.rentalDuration != RentalDuration.halfDay) ...[
                  Expanded(
                      flex: 40,
                      child: Center(
                          child: CustomText('-',
                              style: AppStyle.body15RegularSecondary))),
                  Expanded(
                    flex: 129,
                    child: InkWell(
                      child: CustomTextField(
                        controller: widget.returnDateController,
                        enabled: false,
                        hintText: 'Ngày về',
                      ),
                    ),
                  )
                ]
              ],
            ),
          ],
        );
      },
    );
  }
}
