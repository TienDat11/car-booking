// Flutter / Dart imports
import 'dart:async';
import 'package:flutter/foundation.dart';

// Package / project imports
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/utils/vn_address_parser.dart';
import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/data/request/location/coordinates_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_autocomplete_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_place_detail_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_reverse_geocode_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';
part 'map_state.dart';
part 'map_bloc.freezed.dart';

/// -------------------------
/// MapBloc - Goong Integration
/// -------------------------
class MapBloc extends BaseBloc<MapEvent, MapState> {
  final AppRouter router;
  final FetchGoongAutocompleteUsecase fetchAutocompleteUsecase;
  final FetchGoongPlaceDetailUsecase fetchPlaceDetailUsecase;
  final FetchGoongReverseGeocodeUsecase fetchReverseGeocodeUsecase;
  final LocationDs locationDs;

  final Map<String, List<GoongPlaceEntity>> _cache = {};
  String? _lastQuery;

  static const _defaultCenter = LatLng(21.0285, 105.8542);

  MapBloc(
    this.fetchAutocompleteUsecase,
    this.fetchPlaceDetailUsecase,
    this.fetchReverseGeocodeUsecase,
    this.router,
    this.locationDs,
  ) : super(const MapState()) {
    on<_InitialEvnet>(_onInitial);
    on<_SearchLocationEvent>(
      _onSearchLocation,
      transformer: (events, mapper) => events
          .debounceTime(const Duration(milliseconds: 400))
          .switchMap(mapper),
    );
    on<_SelectLocationByValueEvent>(_onSelectLocationSuggestion);
    on<_SubmitLocationEvent>(_onSubmitLocation);
    on<_UseCurrentLocationEvent>(_onUseCurrentLocation);
    on<_ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onInitial(_InitialEvnet event, Emitter<MapState> emit) async {
    emit(state.copyWith(
      isInitialLoading: true,
      isLoading: true,
      errorMessage: '',
    ));

    LatLng? center;
    GoongPlaceEntity? initialSelected;
    List<GoongPlaceEntity> initialSuggestions = [];

    if (event.initialLocation != null) {
      final loc = event.initialLocation!;
      center = LatLng(loc.coordinatesBody.lat, loc.coordinatesBody.lng);
      initialSelected = GoongPlaceEntity(
        placeId: '',
        description: loc.displayName,
        mainText: loc.name,
        secondaryText: '${loc.district}, ${loc.province}',
        lat: loc.coordinatesBody.lat,
        lng: loc.coordinatesBody.lng,
        district: loc.district,
        commune: loc.ward,
        province: loc.province,
      );
      initialSuggestions = [initialSelected];
    } else {
      try {
        final position = await locationDs.getCurrentPosition();
        if (position != null) {
          center = LatLng(position.latitude, position.longitude);
        } else {
          center = _defaultCenter;
        }
      } catch (e) {
        debugPrint('⚠️ MapBloc: GPS failed, using fallback: $e');
        center = _defaultCenter;
      }
    }

    emit(state.copyWith(
      isInitialLoading: false,
      isLoading: false,
      currentCenter: center,
      selectedLocation: initialSelected,
      fetchSuggestions: initialSuggestions,
      searchStatus: initialSuggestions.isNotEmpty 
          ? SearchStatus.hasResults 
          : SearchStatus.initial,
    ));
  }

  Future<void> _onSearchLocation(
    _SearchLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    final query = event.query.trim();

    if (query.isEmpty) {
      emit(state.copyWith(
        fetchSuggestions: [],
        isLoading: false,
        searchStatus: SearchStatus.initial,
        lastSearchQuery: '',
      ));
      return;
    }

    if (query == _lastQuery) return;
    _lastQuery = query;

    if (_cache.containsKey(query)) {
      final cached = _cache[query]!;
      emit(state.copyWith(
        fetchSuggestions: cached,
        searchStatus: cached.isNotEmpty 
            ? SearchStatus.hasResults 
            : SearchStatus.noResults,
        lastSearchQuery: query,
      ));
      return;
    }

    try {
      emit(state.copyWith(
        isLoading: true,
        searchStatus: SearchStatus.searching,
        lastSearchQuery: query,
      ));

      final suggestions = await fetchAutocompleteUsecase(query);
      _cache[query] = suggestions;

      emit(state.copyWith(
        isLoading: false,
        fetchSuggestions: suggestions,
        searchStatus: suggestions.isNotEmpty 
            ? SearchStatus.hasResults 
            : SearchStatus.noResults,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        searchStatus: SearchStatus.noResults,
        errorMessage: 'Không thể tìm kiếm: ${e.toString()}',
      ));
    }
  }

  Future<void> _onSelectLocationSuggestion(
    _SelectLocationByValueEvent event,
    Emitter<MapState> emit,
  ) async {
    final place = event.location;

    if (place.lat != null && place.lng != null) {
      emit(state.copyWith(
        selectedLocation: place,
        currentCenter: LatLng(place.lat!, place.lng!),
      ));
      return;
    }

    try {
      emit(state.copyWith(
        isLoadingAddress: true,
        selectedLocation: place,
      ));

      final detailedPlace = await fetchPlaceDetailUsecase(place.placeId);

      final mergedPlace = GoongPlaceEntity(
        placeId: detailedPlace.placeId,
        description: place.description.isNotEmpty
            ? place.description
            : detailedPlace.description,
        mainText:
            place.mainText.isNotEmpty ? place.mainText : detailedPlace.mainText,
        secondaryText: place.secondaryText.isNotEmpty
            ? place.secondaryText
            : detailedPlace.secondaryText,
        district: place.district ?? detailedPlace.district,
        commune: place.commune ?? detailedPlace.commune,
        province: place.province ?? detailedPlace.province,
        lat: detailedPlace.lat,
        lng: detailedPlace.lng,
      );

      final updatedSuggestions = state.fetchSuggestions.map((item) {
        if (item.placeId == place.placeId) {
          return mergedPlace;
        }
        return item;
      }).toList();

      emit(state.copyWith(
        isLoadingAddress: false,
        selectedLocation: mergedPlace,
        fetchSuggestions: updatedSuggestions,
        currentCenter: mergedPlace.lat != null && mergedPlace.lng != null
            ? LatLng(mergedPlace.lat!, mergedPlace.lng!)
            : state.currentCenter,
      ));
    } catch (e) {
      debugPrint('⚠️ Failed to fetch place detail: $e');
      emit(state.copyWith(
        isLoadingAddress: false,
        errorMessage: 'Không thể lấy thông tin địa điểm',
      ));
    }
  }

  Future<void> _onSubmitLocation(
    _SubmitLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    final selected = state.selectedLocation;

    if (selected == null) {
      emit(state.copyWith(errorMessage: 'Vui lòng chọn địa điểm'));
      return;
    }

    if (selected.lat == null || selected.lng == null) {
      try {
        emit(state.copyWith(isLoadingAddress: true));
        final detailedPlace = await fetchPlaceDetailUsecase(selected.placeId);

        if (detailedPlace.lat == null || detailedPlace.lng == null) {
          emit(state.copyWith(
            isLoadingAddress: false,
            errorMessage: 'Không thể lấy tọa độ địa điểm',
          ));
          return;
        }

        final mergedPlace = GoongPlaceEntity(
          placeId: detailedPlace.placeId,
          description: selected.description.isNotEmpty
              ? selected.description
              : detailedPlace.description,
          mainText: selected.mainText.isNotEmpty
              ? selected.mainText
              : detailedPlace.mainText,
          secondaryText: selected.secondaryText.isNotEmpty
              ? selected.secondaryText
              : detailedPlace.secondaryText,
          district: selected.district ?? detailedPlace.district,
          commune: selected.commune ?? detailedPlace.commune,
          province: selected.province ?? detailedPlace.province,
          lat: detailedPlace.lat,
          lng: detailedPlace.lng,
        );

        emit(state.copyWith(
          isLoadingAddress: false,
          selectedLocation: mergedPlace,
        ));

        _submitWithPlace(mergedPlace);
        return;
      } catch (e) {
        emit(state.copyWith(
          isLoadingAddress: false,
          errorMessage: 'Không thể lấy thông tin địa điểm',
        ));
        return;
      }
    }

    _submitWithPlace(selected);
  }

  Future<void> _onUseCurrentLocation(
    _UseCurrentLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoadingAddress: true));

      final position = await locationDs.getCurrentPosition();
      if (position == null) {
        emit(state.copyWith(
          isLoadingAddress: false,
          errorMessage: 'Không thể lấy vị trí hiện tại',
        ));
        return;
      }

      final lat = position.latitude;
      final lng = position.longitude;

      final geocode = await fetchReverseGeocodeUsecase(lat, lng);

      final place = GoongPlaceEntity(
        placeId: geocode.placeId ?? '',
        description: geocode.formattedAddress,
        mainText: geocode.formattedAddress.split(',').first,
        secondaryText: geocode.formattedAddress.split(',').skip(1).join(',').trim(),
        lat: geocode.lat,
        lng: geocode.lng,
      );

      emit(state.copyWith(
        isLoadingAddress: false,
        currentCenter: LatLng(lat, lng),
        selectedLocation: place,
        fetchSuggestions: [place],
        searchStatus: SearchStatus.hasResults,
      ));
    } catch (e) {
      debugPrint('⚠️ MapBloc: Use current location failed: $e');
      emit(state.copyWith(
        isLoadingAddress: false,
        errorMessage: 'Không thể lấy địa chỉ hiện tại',
      ));
    }
  }

  void _onClearSearch(
    _ClearSearchEvent event,
    Emitter<MapState> emit,
  ) {
    _lastQuery = null;
    emit(state.copyWith(
      fetchSuggestions: [],
      selectedLocation: null,
      searchStatus: SearchStatus.initial,
      lastSearchQuery: '',
    ));
  }

  void _submitWithPlace(GoongPlaceEntity place) {
    final parsed = parseVietnameseAddress(place.description);

    final location = LocationBody(
      coordinatesBody: CoordinatesBody(
        lat: place.lat!,
        lng: place.lng!,
      ),
      displayName: place.description,
      name: place.mainText.isNotEmpty ? place.mainText : (parsed.name ?? ''),
      houseNumber: parsed.houseNumber ?? '',
      extra: parsed.extra ?? '',
      district: place.district ?? parsed.district ?? '',
      ward: place.commune ?? parsed.ward ?? '',
      province: place.province ?? parsed.province ?? '',
      street: parsed.street ?? '',
    );

    router.pop<LocationBody?>(location);
  }
}
