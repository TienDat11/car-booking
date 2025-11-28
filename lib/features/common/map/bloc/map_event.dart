part of 'map_bloc.dart';

@freezed
class MapEvent extends BaseEvent with _$MapEvent {
  const factory MapEvent.initial() = _InitialEvnet;
  const factory MapEvent.searchLocation(String query) = _SearchLocationEvent;
  const factory MapEvent.selectLocationByValue(PlaceResult location) =
      _SelectLocationByValueEvent;
  const factory MapEvent.submitLocation() = _SubmitLocationEvent;

  const factory MapEvent.onMapTap(double lat, double lng) = _OnMapTapEvent;
  const factory MapEvent.getAddressFromCoordinates(double lat, double lng) = _GetAddressFromCoordinatesEvent;
}
