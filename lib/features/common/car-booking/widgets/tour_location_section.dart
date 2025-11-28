import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_indicator.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/core/widgets/text/custom_search_suggest.dart';
import 'package:carbooking/domain/enums/trip_scope.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/car-booking/widgets/pickup_location_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TourLocationSection extends StatelessWidget {
  final CarBookingBloc bloc;
  final TextEditingController provinceController;

  const TourLocationSection({
    super.key,
    required this.bloc,
    required this.provinceController,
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
                BlocSelector<CarBookingBloc, CarBookingState,
                    (TripScope, String?, String?)>(
                  selector: (CarBookingState state) {
                    return (
                      state.tripScope,
                      state.currentProvince,
                      state.tourProvinceSelected
                    );
                  },
                  builder: (BuildContext context, state) {
                    final tripScope = state.$1;
                    final currentProvince = state.$2;
                    final tourProvinceSelected = state.$3;
                    if (tripScope == TripScope.INTERPROVINCIAL) {
                      provinceController.text = tourProvinceSelected ?? '';
                    } else {
                      provinceController.text = currentProvince ?? '';
                    }
                    print(tourProvinceSelected);
                    return IntrinsicHeight(
                      child: Row(
                        children: [
                          Flexible(
                            flex: 129,
                            child: CustomDropdown<TripScope>(
                              value: tripScope,
                              items: TripScope.values.toList(),
                              itemLabelBuilder: (item) => item.title,
                              selectedTextStyle:
                                  AppStyle.body15RegularSecondary.copyWith(
                                color: AppColor.textPrimary,
                              ),
                              unselectedTextStyle:
                                  AppStyle.body15RegularSecondary,
                              onChanged: (value) {
                                if (value != null) {
                                  bloc.add(
                                      CarBookingEvent.selectTripScope(value));
                                }
                              },
                            ),
                          ),
                          SizedBox(width: AppSizes.width.w12),
                          Flexible(
                            flex: 157,
                            child: CustomSearchSuggest<String>(
                              controller: provinceController,
                              validator: ValidateUtils.validateProvince,
                              enabled: tripScope == TripScope.INTRACITY
                                  ? false
                                  : true,
                              hintText: "Nhập tỉnh thành",
                              suffixIcon: const Icon(Icons.location_on),
                              fetchSuggestions: (query) async {
                                final provinces = TripScope.provinces;
                                if (query.trim().isEmpty) return provinces;
                                return provinces
                                    .where((p) => p
                                        .toLowerCase()
                                        .contains(query.toLowerCase()))
                                    .toList();
                              },
                              itemBuilder: (context, item) =>
                                  ListTile(title: Text(item)),
                              onSelected: (value) {
                                bloc.add(CarBookingEvent.selectProvince(value));
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
