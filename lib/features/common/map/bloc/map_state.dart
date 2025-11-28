part of 'map_bloc.dart';

@freezed
class MapState with _$MapState implements BaseState {
  @Implements<BaseState>()
  const factory MapState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default([]) List<PlaceResult> fetchSuggestions,
    PlaceResult? selectedLocation,
    // 🆕 Thêm state để track số lần click
    @Default(0) int clickCount,
    @Default(false) bool isLoadingAddress,
  }) = _MapState;
}
