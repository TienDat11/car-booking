part of 'map_bloc.dart';

enum SearchStatus {
  initial,    // Chưa search gì
  searching,  // Đang loading
  hasResults, // Có kết quả
  noResults,  // Đã search nhưng không có kết quả
}

@freezed
class MapState with _$MapState implements BaseState {
  @Implements<BaseState>()
  const factory MapState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default([]) List<GoongPlaceEntity> fetchSuggestions,
    GoongPlaceEntity? selectedLocation,
    @Default(0) int clickCount,
    @Default(false) bool isLoadingAddress,
    LatLng? currentCenter,
    @Default(SearchStatus.initial) SearchStatus searchStatus,
    @Default('') String lastSearchQuery,
  }) = _MapState;
}
