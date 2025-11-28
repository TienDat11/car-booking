import 'dart:async';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:carbooking/features/common/map/bloc/map_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_back_button.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/map/custom_map.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:map4d_map/map4d_map.dart';

@RoutePage()
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late final MapBloc _bloc;
  MFMapViewController? _mapController; // ✅ khai báo controller

  @override
  void initState() {
    _bloc = di.get<MapBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const MapEvent.initial());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: context.unfocus,
      child: BaseView.bloc(
        bloc: _bloc,
        baseLoading: false,
        body: BlocBuilder<MapBloc, MapState>(
          builder: (context, state) {
            return Stack(
              children: [
                Positioned.fill(
                  bottom: context.screenHeight * 335 / 824,
                  child: BlocListener<MapBloc, MapState>(
                    listenWhen: (prev, curr) =>
                        prev.selectedLocation != curr.selectedLocation,
                    listener: (context, state) {
                      final location = state.selectedLocation;
                      if (location != null) {
                        _mapController?.animateCamera(
                          MFCameraUpdate.newLatLngZoom(
                            MFLatLng(
                              location.location?.lat ?? 0,
                              location.location?.lng ?? 0,
                            ),
                            16,
                          ),
                        );
                      }
                    },
                    child: Map4dCustom(
                      key: const ValueKey('main_map'),
                      onMapCreated: (controller) {
                        _mapController = controller;
                      },
                      location: MFLatLng(
                        state.selectedLocation?.location?.lat ?? 0,
                        state.selectedLocation?.location?.lng ?? 0,
                      ),
                      markers: state.fetchSuggestions
                          .map(
                            (place) => MFMarker(
                              position: MFLatLng(
                                place.location?.lat ?? 0,
                                place.location?.lng ?? 0,
                              ),
                              infoWindow: MFInfoWindow(title: place.name ?? ''),
                              markerId: MFMarkerId(place.name ?? ''),
                            ),
                          )
                          .toSet(),
                    ),
                  ),
                ),
                _buildSearchLocation(context),
              ],
            );
          },
        ),
        bottomSheet: BlocSelector<MapBloc, MapState, (bool, List<PlaceResult>)>(
          selector: (state) => (state.isLoading, state.fetchSuggestions),
          builder: (context, state) {
            final isLoading = state.$1;
            final fetchSuggestions = state.$2;
            if (isLoading) {
              return _buildShimmerBottomSheet(context);
            }

            return _buildBottomSheet(context, fetchSuggestions);
          },
        ),
      ),
    );
  }

  Widget _buildBottomSheet(
      BuildContext context, List<PlaceResult> fetchSuggestions) {
    if (fetchSuggestions.isEmpty) {
      return Container(
        width: double.infinity,
        height: context.screenHeight * 335 / 824,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        decoration: BoxDecoration(
          color: AppColor.surfaceWhite,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
          boxShadow: [AppShadow.medium],
        ),
        child: Center(
          child: CustomText(
            'Không tìm thấy địa chỉ nào',
            style: AppStyle.body15RegularSecondary,
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      height: context.screenHeight * 335 / 824,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: fetchSuggestions.length,
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 16.0),
              itemBuilder: (context, index) {
                final suggestion = fetchSuggestions[index];
                return GestureDetector(
                  onTap: () {
                    context.unfocus();
                    _bloc.add(MapEvent.selectLocationByValue(suggestion));
                  },
                  child: _buildLocationSuggestionItem(data: suggestion),
                );
              },
            ),
          ),
          CustomButton(
            text: 'Chọn điểm đến này',
            height: AppSizes.height.h56,
            icon: AppSvgs.locationOutlineSvg,
            onPressed: () {
              _bloc.add(const MapEvent.submitLocation());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerBottomSheet(BuildContext context) {
    return Container(
      width: double.infinity,
      height: context.screenHeight * 335 / 824,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => _buildShimmerSuggestionItem(),
      ),
    );
  }

  Widget _buildLocationSuggestionItem({PlaceResult? data}) {
    return BlocSelector<MapBloc, MapState, PlaceResult?>(
      selector: (state) => state.selectedLocation,
      builder: (context, selectedLocation) {
        final selected = data != null &&
            selectedLocation != null &&
            data == selectedLocation;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: selected ? AppColor.primaryLight : Colors.transparent,
            border: Border.all(
              color: selected ? AppColor.primary : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      data?.name ?? '',
                      style: AppStyle.heading16SemiBoldTextPrimary,
                    ),
                    SizedBox(height: AppSizes.height.h4),
                    CustomText(
                      data?.address ?? '',
                      style: AppStyle.body15RegularSecondary,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSizes.width.w12),
              SvgPicture.asset(
                selected
                    ? AppSvgs.radioSelectedSvg
                    : AppSvgs.radioUnselectedSvg,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchLocation(BuildContext context) {
    return Positioned(
      left: 15.89,
      right: 15.89,
      top: MediaQuery.of(context).padding.top + 22,
      child: Row(
        children: [
          const CustomBackButton(),
          SizedBox(width: AppSizes.width.w16),
          Expanded(
            child: CustomTextField(
              hintText: 'Nhập điểm tìm kiếm',
              onTap: () {},
              onChanged: (value) {
                if (value.trim().length >= 2) {
                  _bloc.add(MapEvent.searchLocation(value));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerSuggestionItem() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 180, color: Colors.white),
                const SizedBox(height: 8),
                Container(height: 12, width: 120, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
