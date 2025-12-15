import 'dart:math' as math;
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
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
import 'package:carbooking/core/widgets/map/goong_map_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

const double _kMinBottomSheetHeight = 280.0;
const double _kMaxBottomSheetHeight = 400.0;
const double _kBottomSheetRatio = 335 / 824;

@RoutePage()
class MapScreen extends StatefulWidget {
  final LocationBody? initialLocation;

  const MapScreen({super.key, this.initialLocation});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

const double _kLongDistanceThresholdKm = 100.0;

class _MapScreenState extends State<MapScreen> {
  late final MapBloc _bloc;
  MaplibreMapController? _mapController;
  late final TextEditingController _searchController;
  LatLng? _lastCameraPosition;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<MapBloc>();
    _searchController = TextEditingController();

    if (widget.initialLocation != null) {
      _searchController.text = widget.initialLocation!.displayName;
    }

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(MapEvent.initial(initialLocation: widget.initialLocation));
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchClear() {
    _bloc.add(const MapEvent.clearSearch());
  }

  double _getBottomSheetHeight(BuildContext context) {
    final screenHeight = context.screenHeight;
    final calculated = screenHeight * _kBottomSheetRatio;
    return math.max(_kMinBottomSheetHeight, math.min(calculated, _kMaxBottomSheetHeight));
  }

  bool _isSmallScreen(BuildContext context) {
    return context.screenHeight < 700;
  }

  double _calculateDistanceKm(LatLng from, LatLng to) {
    const double earthRadiusKm = 6371.0;
    final dLat = _toRadians(to.latitude - from.latitude);
    final dLng = _toRadians(to.longitude - from.longitude);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(from.latitude)) *
            math.cos(_toRadians(to.latitude)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _toRadians(double degrees) => degrees * math.pi / 180;

  Future<void> _smartMoveCamera(LatLng target, {double zoom = 16}) async {
    if (_mapController == null) return;

    try {
      final cameraUpdate = CameraUpdate.newLatLngZoom(target, zoom);

      if (_lastCameraPosition != null) {
        final distanceKm = _calculateDistanceKm(_lastCameraPosition!, target);

        if (distanceKm > _kLongDistanceThresholdKm) {
          await _mapController!.moveCamera(cameraUpdate);
          debugPrint('MapScreen: Long distance ($distanceKm km) - using moveCamera');
        } else {
          await _mapController!.animateCamera(cameraUpdate);
        }
      } else {
        await _mapController!.moveCamera(cameraUpdate);
      }

      _lastCameraPosition = target;
    } catch (e) {
      debugPrint('MapScreen camera move failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: context.unfocus,
      child: BaseView.bloc(
        bloc: _bloc,
        baseLoading: false,
        body: BlocListener<MapBloc, MapState>(
          listenWhen: (prev, curr) =>
              prev.selectedLocation != curr.selectedLocation &&
              curr.selectedLocation != null,
          listener: (context, state) {
            final mainText = state.selectedLocation?.mainText ?? '';
            if (mainText.isNotEmpty && _searchController.text != mainText) {
              _searchController.text = mainText;
              _searchController.selection = TextSelection.fromPosition(
                TextPosition(offset: mainText.length),
              );
            }
          },
          child: BlocBuilder<MapBloc, MapState>(
            builder: (context, state) {
              if (state.isInitialLoading || state.currentCenter == null) {
                return const Center(child: CircularProgressIndicator());
              }

              final bottomSheetHeight = _getBottomSheetHeight(context);
              return Stack(
                children: [
                  Positioned.fill(
                    bottom: bottomSheetHeight,
                    child: BlocListener<MapBloc, MapState>(
                      listenWhen: (prev, curr) =>
                          prev.selectedLocation != curr.selectedLocation &&
                          curr.selectedLocation?.lat != null &&
                          curr.selectedLocation?.lng != null,
                      listener: (context, state) {
                        final location = state.selectedLocation;
                        if (location != null &&
                            location.lat != null &&
                            location.lng != null) {
                          _smartMoveCamera(
                            LatLng(location.lat!, location.lng!),
                            zoom: 16,
                          );
                        }
                      },
                      child: GoongMapWidget(
                        key: const ValueKey('goong_map'),
                        initialCenter: state.currentCenter,
                        initialZoom: 15,
                        onMapReady: (controller) {
                          _mapController = controller;
                        },
                        location: state.selectedLocation?.lat != null &&
                                state.selectedLocation?.lng != null
                            ? LatLng(
                                state.selectedLocation!.lat!,
                                state.selectedLocation!.lng!,
                              )
                            : null,
                        markers: _buildMarkers(state.fetchSuggestions),
                        showCenterMarker: state.selectedLocation != null,
                      ),
                    ),
                  ),
                  _buildSearchLocation(context),
                  if (state.isLoadingAddress)
                    Positioned.fill(
                      bottom: bottomSheetHeight,
                      child: Container(
                        color: Colors.black.withOpacity(0.1),
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        bottomSheet: BlocSelector<MapBloc, MapState,
            (SearchStatus, List<GoongPlaceEntity>, String)>(
          selector: (state) => (
            state.searchStatus,
            state.fetchSuggestions,
            state.lastSearchQuery,
          ),
          builder: (context, data) {
            final searchStatus = data.$1;
            final fetchSuggestions = data.$2;
            final lastQuery = data.$3;

            return _buildBottomSheetByStatus(
              context,
              searchStatus,
              fetchSuggestions,
              lastQuery,
            );
          },
        ),
      ),
    );
  }

  List<GoongMarker> _buildMarkers(List<GoongPlaceEntity> places) {
    return places
        .where((p) => p.lat != null && p.lng != null)
        .map((place) => GoongMarker(
              position: LatLng(place.lat!, place.lng!),
              title: place.mainText,
            ))
        .toList();
  }

  Widget _buildBottomSheetByStatus(
    BuildContext context,
    SearchStatus status,
    List<GoongPlaceEntity> suggestions,
    String lastQuery,
  ) {
    switch (status) {
      case SearchStatus.initial:
        return _buildInitialStateBottomSheet(context);
      case SearchStatus.searching:
        return _buildShimmerBottomSheet(context);
      case SearchStatus.hasResults:
        return _buildResultsBottomSheet(context, suggestions);
      case SearchStatus.noResults:
        return _buildNoResultsBottomSheet(context, lastQuery);
    }
  }

  Widget _buildInitialStateBottomSheet(BuildContext context) {
    final isSmall = _isSmallScreen(context);
    final iconSize = isSmall ? 60.0 : 80.0;
    final iconInnerSize = isSmall ? 30.0 : 40.0;

    return Container(
      width: double.infinity,
      height: _getBottomSheetHeight(context),
      padding: EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: isSmall ? 16.0 : 24.0,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: Column(
        children: [
          _buildUseCurrentLocationButton(),
          SizedBox(height: isSmall ? 12 : 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: iconSize,
                    height: iconSize,
                    decoration: const BoxDecoration(
                      color: AppColor.primaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.search_rounded,
                      size: iconInnerSize,
                      color: AppColor.primary,
                    ),
                  ),
                  SizedBox(height: isSmall ? 12 : 20),
                  CustomText(
                    'Tìm kiếm địa điểm',
                    style: AppStyle.heading16SemiBoldTextPrimary,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 32),
                    child: CustomText(
                      'Nhập tên đường, tòa nhà hoặc địa điểm bạn muốn đến',
                      style: AppStyle.body15RegularSecondary,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsBottomSheet(BuildContext context, String query) {
    final isSmall = _isSmallScreen(context);
    final iconSize = isSmall ? 60.0 : 80.0;
    final iconInnerSize = isSmall ? 30.0 : 40.0;
    final displayQuery = query.length > 30 ? '${query.substring(0, 30)}...' : query;

    return Container(
      width: double.infinity,
      height: _getBottomSheetHeight(context),
      padding: EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: isSmall ? 16.0 : 24.0,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: Column(
        children: [
          _buildUseCurrentLocationButton(),
          SizedBox(height: isSmall ? 12 : 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: iconSize,
                    height: iconSize,
                    decoration: const BoxDecoration(
                      color: AppColor.orange100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.location_off_rounded,
                      size: iconInnerSize,
                      color: AppColor.orange500,
                    ),
                  ),
                  SizedBox(height: isSmall ? 12 : 20),
                  CustomText(
                    'Không tìm thấy kết quả',
                    style: AppStyle.heading16SemiBoldTextPrimary,
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 32),
                    child: CustomText(
                      'Không tìm thấy địa điểm nào cho "$displayQuery". Hãy thử tìm kiếm với từ khóa khác.',
                      style: AppStyle.body15RegularSecondary,
                      textAlign: TextAlign.center,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsBottomSheet(
    BuildContext context,
    List<GoongPlaceEntity> suggestions,
  ) {
    final isSmall = _isSmallScreen(context);
    final buttonHeight = isSmall ? 48.0 : 56.0;

    return Container(
      width: double.infinity,
      height: _getBottomSheetHeight(context),
      padding: EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: isSmall ? 12.0 : 24.0,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: suggestions.length,
              padding: EdgeInsets.only(bottom: isSmall ? 8.0 : 16.0),
              itemBuilder: (context, index) {
                final suggestion = suggestions[index];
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
          SafeArea(
            top: false,
            child: CustomButton(
              text: 'Chọn điểm đến này',
              height: buttonHeight,
              icon: AppSvgs.locationOutlineSvg,
              onPressed: () {
                _bloc.add(const MapEvent.submitLocation());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCurrentLocationButton() {
    final isSmall = _isSmallScreen(context);
    final iconContainerSize = isSmall ? 36.0 : 44.0;
    final iconSize = isSmall ? 18.0 : 22.0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          context.unfocus();
          _bloc.add(const MapEvent.useCurrentLocation());
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 12 : 16,
            vertical: isSmall ? 10 : 14,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColor.neutral200),
            color: AppColor.surfaceGrey,
          ),
          child: Row(
            children: [
              Container(
                width: iconContainerSize,
                height: iconContainerSize,
                decoration: const BoxDecoration(
                  color: AppColor.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.my_location_rounded,
                  color: Colors.white,
                  size: iconSize,
                ),
              ),
              SizedBox(width: isSmall ? 10 : 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      'Sử dụng vị trí hiện tại',
                      style: AppStyle.heading16SemiBoldTextPrimary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      'Xác định vị trí của bạn qua GPS',
                      style: AppStyle.body14RegularTextSecondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColor.neutral400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerBottomSheet(BuildContext context) {
    final isSmall = _isSmallScreen(context);

    return Container(
      width: double.infinity,
      height: _getBottomSheetHeight(context),
      padding: EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: isSmall ? 12.0 : 24.0,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
        boxShadow: [AppShadow.medium],
      ),
      child: ListView.builder(
        itemCount: isSmall ? 3 : 5,
        itemBuilder: (context, index) => _buildShimmerSuggestionItem(),
      ),
    );
  }

  Widget _buildLocationSuggestionItem({GoongPlaceEntity? data}) {
    final isSmall = _isSmallScreen(context);

    return BlocSelector<MapBloc, MapState, GoongPlaceEntity?>(
      selector: (state) => state.selectedLocation,
      builder: (context, selectedLocation) {
        final selected = data != null &&
            selectedLocation != null &&
            data.placeId == selectedLocation.placeId;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isSmall ? 12.0 : 16.0,
            vertical: isSmall ? 10.0 : 12.0,
          ),
          margin: EdgeInsets.symmetric(vertical: isSmall ? 4 : 6),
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomText(
                      data?.mainText ?? '',
                      style: AppStyle.heading16SemiBoldTextPrimary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: isSmall ? 2 : 4),
                    CustomText(
                      data?.secondaryText ?? '',
                      style: AppStyle.body15RegularSecondary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                selected
                    ? AppSvgs.radioSelectedSvg
                    : AppSvgs.radioUnselectedSvg,
                width: 24,
                height: 24,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchLocation(BuildContext context) {
    return Positioned(
      left: 12.0,
      right: 12.0,
      top: MediaQuery.of(context).padding.top + 16,
      child: Row(
        spacing: AppSizes.width.w12,
        children: [
          const CustomBackButton(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withOpacity(0.12),
                    blurRadius: 8.0,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: CustomTextField(
                autofocus: true,
                controller: _searchController,
                hintText: 'Nhập điểm tìm kiếm',
                onTap: () {},
                onChanged: (value) {
                  if (value.trim().isEmpty) {
                    _bloc.add(const MapEvent.clearSearch());
                  } else if (value.trim().length >= 2) {
                    _bloc.add(MapEvent.searchLocation(value));
                  }
                },
                onClear: _onSearchClear,
              ),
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
