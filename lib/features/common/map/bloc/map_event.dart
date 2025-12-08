part of 'map_bloc.dart';

@freezed
class MapEvent extends BaseEvent with _$MapEvent {
  const factory MapEvent.initial({LocationBody? initialLocation}) = _InitialEvnet;
  const factory MapEvent.searchLocation(String query) = _SearchLocationEvent;
  const factory MapEvent.selectLocationByValue(GoongPlaceEntity location) =
      _SelectLocationByValueEvent;
  const factory MapEvent.submitLocation() = _SubmitLocationEvent;
  const factory MapEvent.useCurrentLocation() = _UseCurrentLocationEvent;
  const factory MapEvent.clearSearch() = _ClearSearchEvent;
}
