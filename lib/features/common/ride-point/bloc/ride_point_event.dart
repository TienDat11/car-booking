part of 'ride_point_bloc.dart';

@freezed
class RidePointEvent extends BaseEvent with _$RidePointEvent {
  const factory RidePointEvent.initial() = Initial;
  const factory RidePointEvent.loadMore() = OnTapLoadMore;
}
