import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/features/common/car-booking/widgets/rose_fee_widget.dart';
import 'package:carbooking/domain/enums/type_price.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';

class PriceAndCommissionSection extends StatelessWidget {
  final CarBookingBloc bloc;
  final TextEditingController customerPriceController;
  final TextEditingController commissionPriceController;

  const PriceAndCommissionSection({
    super.key,
    required this.bloc,
    required this.customerPriceController,
    required this.commissionPriceController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CarBookingBloc, CarBookingState,
        (TypePrice, int, double)>(selector: (CarBookingState state) {
      return (state.typePrice, state.percentValue, state.commissionPoint);
    }, builder: (BuildContext context, state) {
      final typePrice = state.$1;
      final percentValue = state.$2;
      final commissionPoint = state.$3;
      return Column(
        spacing: AppSizes.height.h12,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Nhập giá
          RequiredTextField(
            isHorizontal: true,
            controller: customerPriceController,
            validator: (value) =>
                ValidateUtils.validateRequired(value, 'giá thu khách'),
            labelText: 'Giá thu khách',
            hintText: 'Nhập giá thu khách (đ)',
            textInputType: TextInputType.number,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: (value) {
              bloc.add(CarBookingEvent.customerPriceOnchange(value));
            },
          ),
          // Hiển thị hoa hồng tính toán
          RoseFeeWidget(value: commissionPoint),
          // Loại giá + % hoa hồng
          Row(
            spacing: AppSizes.width.w12,
            children: [
              Flexible(
                  child: CustomDropdown<TypePrice>(
                value: typePrice,
                items: TypePrice.values.toList(),
                itemLabelBuilder: (item) => item.title,
                onChanged: (value) {
                  if (value != null) {
                    commissionPriceController.clear();
                    bloc.add(CarBookingEvent.selectTypePrice(value));
                  }
                },
              )),
              Flexible(
                child: typePrice == TypePrice.PERCENT
                    ? CustomDropdown<int>(
                        value: percentValue,
                        items: TypePrice.percentOptions.toList(),
                        itemLabelBuilder: (item) => '$item %',
                        onChanged: (value) {
                          if (value != null) {
                            bloc.add(CarBookingEvent.percentOnChange(value));
                          }
                        },
                      )
                    : CustomTextField(
                        controller: commissionPriceController,
                        hintText: 'Nhập hoa hồng (đ)',
                        textInputType: TextInputType.number,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        onChanged: (value) {
                          bloc.add(
                              CarBookingEvent.commistionPriceOnchange(value));
                        },
                      ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
