part of 'activity_trip_detail_bloc.dart';

@freezed
class ActivityTripDetailState
    with _$ActivityTripDetailState
    implements BaseState {
  @Implements<BaseState>()
  const factory ActivityTripDetailState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default(false) bool isCreatingRoom,
    @Default('') String errorMessage,
    @Default('') String currentUserId,
    RoomsChatHistoryEntity? room,
    TripDetailEntity? tripDetail,
    String? roomCreatorId,
  }) = _ActivityTripDetailState;
}
