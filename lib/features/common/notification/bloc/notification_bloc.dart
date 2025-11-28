import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/data/request/notification/notification_req.dart';
import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:carbooking/domain/usecases/notification/observe_notification_usecase.dart';
import 'package:carbooking/domain/usecases/notification/show_user_notifi_usecase.dart';

import 'package:carbooking/features/common/account-profile/bloc/account_profile_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_event.dart';
part 'notification_state.dart';
part 'notification_bloc.freezed.dart';

class NotificationBloc extends BaseBloc<NotificationEvent, NotificationState> {
  final ShowUserNotifiUsecase showUserNotifiUsecase;
  final ObserveNotificationUsecase observeNotificationUsecase;
  NotificationBloc(this.showUserNotifiUsecase, this.observeNotificationUsecase)
      : super(NotificationState()) {
    on<_InitialEvent>(_onInitial);
    on<_NotificationListenerEvent>(_onNotificationListener);
  }
  StreamSubscription? _notificationsSub;
  Future<void> _onInitial(
      _InitialEvent event, Emitter<NotificationState> emit) async {
    try {
      emit(state.copyWith(isLoading: true));
      await showUserNotifiUsecase(NotificationReq(limit: 0, offset: 0));
      _notificationsSub = observeNotificationUsecase().listen(
        (notifications) {
          add(NotificationEvent.notificationListener(notifications));
           
        },
        onError: (e) {
          emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
        },
        onDone: () {
          emit(state.copyWith(isLoading: false));
        },
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onNotificationListener(
      _NotificationListenerEvent event, Emitter<NotificationState> emit) async {
        print('[Notifi] ${event.notifications}');
    emit(state.copyWith(notifications: event.notifications, isLoading: false,));
  }

  @override
  Future<void> close() async {
    await _notificationsSub?.cancel();
    return super.close();
  }
}
