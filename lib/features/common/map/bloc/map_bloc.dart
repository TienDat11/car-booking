// Flutter / Dart imports
import 'dart:async';
import 'dart:convert'; // cho trường hợp parse JSON từ String
import 'package:flutter/foundation.dart'; // compute

// Package / project imports
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/utils/vn_address_parser.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/data/request/location/coordinates_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:carbooking/domain/usecases/map4d/fetch_geo_code_usecase.dart';
import 'package:carbooking/domain/usecases/map4d/fetch_nearby_search_usecase.dart';
import 'package:carbooking/domain/usecases/map4d/fetch_suggestion_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

part 'map_event.dart';
part 'map_state.dart';
part 'map_bloc.freezed.dart';

/// -------------------------
/// Top-level helper functions used by compute()
/// compute() requires a top-level or static function and the message must be simple
/// -------------------------

/// Nếu usecase trả về JSON string (thô)
List<PlaceResult> _parsePlaceResultsFromJsonString(String body) {
  final Map<String, dynamic> jsonData =
      jsonDecode(body) as Map<String, dynamic>;
  final list = (jsonData['results'] ?? jsonData['data'] ?? []) as List<dynamic>;
  return list
      .map((e) => PlaceResult.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();
}

/// Nếu usecase trả về List<dynamic> (mỗi item là Map)
List<PlaceResult> _parsePlaceResultsFromList(List<dynamic> data) {
  return data
      .map((e) => PlaceResult.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();
}

/// -------------------------
/// MapBloc
/// -------------------------
class MapBloc extends BaseBloc<MapEvent, MapState> {
  final AppRouter router;
  final FetchSuggestionUsecase fetchSuggestionUsecase;
  final FetchGeoCodeUsecase fetchGeoCodeUsecase;
  final FetchNearbySearchUsecase fetchNearbySearchUsecase;

  final Map<String, List<PlaceResult>> _cache = {};
  String? _lastQuery;

  MapBloc(
    this.fetchSuggestionUsecase,
    this.router,
    this.fetchGeoCodeUsecase,
    this.fetchNearbySearchUsecase,
  ) : super(MapState()) {
    on<_InitialEvnet>(_onInitial);
    on<_SearchLocationEvent>(
      _onSearchLocation,
      transformer: (events, mapper) => events
          .debounceTime(const Duration(milliseconds: 400))
          .switchMap(mapper),
    );
    on<_SelectLocationByValueEvent>(_onSelectLocationSuggestion);
    on<_SubmitLocationEvent>(_onSubmitLocation);
  }

  /// Helper chung: đảm bảo convert về List<PlaceResult> bằng isolate nếu cần
  Future<List<PlaceResult>> _toPlaceResultList(dynamic raw) async {
    if (raw == null) return [];
    // already typed
    if (raw is List<PlaceResult>) return raw;
    // raw is String JSON
    if (raw is String) {
      try {
        // chạy parse trong isolate
        return await compute(_parsePlaceResultsFromJsonString, raw);
      } catch (_) {
        // fallback: return empty
        return [];
      }
    }
    // raw is List<dynamic> (Map)
    if (raw is List) {
      try {
        // compute requires message to be JSON-encodable (List of maps is ok)
        return await compute(_parsePlaceResultsFromList, raw);
      } catch (_) {
        // try local conversion as fallback
        return raw
            .map((e) => PlaceResult.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    }
    // default empty
    return [];
  }

  Future<void> _onInitial(_InitialEvnet event, Emitter<MapState> emit) async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: ''));
      final rawInitial = await fetchNearbySearchUsecase();

      // convert bằng isolate nếu cần
      final initialLocatons = await _toPlaceResultList(rawInitial);

      emit(state.copyWith(
        isLoading: false,
        errorMessage: '',
        fetchSuggestions: initialLocatons,
        selectedLocation:
            initialLocatons.isNotEmpty ? initialLocatons.first : null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage:
            e is AppException ? e.message : 'Failed to initialize map',
      ));
    }
  }

  Future<void> _onSearchLocation(
    _SearchLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      emit(state.copyWith(fetchSuggestions: [], isLoading: false));
      return;
    }
    if (query == _lastQuery) return;
    _lastQuery = query;

    if (_cache.containsKey(query)) {
      emit(state.copyWith(fetchSuggestions: _cache[query]!));
      return;
    }

    try {
      emit(state.copyWith(isLoading: true));
      final rawSuggestions = await fetchSuggestionUsecase(query);

      // convert to List<PlaceResult> bằng isolate khi cần
      final suggestions = await _toPlaceResultList(rawSuggestions);

      // cache
      _cache[query] = suggestions;

      emit(state.copyWith(
        isLoading: false,
        fetchSuggestions: suggestions,
        selectedLocation: suggestions.isNotEmpty ? suggestions.first : null,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onSelectLocationSuggestion(
    _SelectLocationByValueEvent event,
    Emitter<MapState> emit,
  ) async {
    emit(state.copyWith(selectedLocation: event.location));
  }

  Future<void> _onSubmitLocation(
      _SubmitLocationEvent event, Emitter<MapState> emit) async {
    if (state.selectedLocation == null) {
      emit(state.copyWith(errorMessage: 'Vui lòng chọn địa điểm'));
      return;
    }
    final parsed =
        parseVietnameseAddress(state.selectedLocation?.address ?? '');
    final location = LocationBody(
      coordinatesBody: CoordinatesBody(
        lat: state.selectedLocation!.location!.lat!,
        lng: state.selectedLocation!.location!.lng!,
      ),
      displayName: parsed.displayName ?? '',
      name: state.selectedLocation?.name ?? parsed.name ?? '',
      houseNumber: parsed.houseNumber ?? '',
      extra: parsed.extra ?? '',
      district: parsed.district ?? '',
      ward: parsed.ward ?? '',
      province: parsed.province ?? '',
      street: parsed.street ?? '',
    );
    router.pop<LocationBody?>(location);
  }
}
