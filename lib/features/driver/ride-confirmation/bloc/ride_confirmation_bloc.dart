// Package imports:
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';

part 'ride_confirmation_event.dart';
part 'ride_confirmation_state.dart';
part 'ride_confirmation_bloc.freezed.dart';

class RideConfirmationBloc
    extends BaseBloc<RideConfirmationEvent, RideConfirmationState> {
  final AppRouter router;
  RideConfirmationBloc({required this.router})
      : super(RideConfirmationState()) {
    on<InitialEvent>(_onInitial);
    on<CancelTripPressed>(_onCancelTripPressed);
    on<ContactCustomerPressed>(_onContactCustomerPressed);
    on<SendMessageToBookerPressed>(_onSendMessageToBookerPressed);
  }
}

extension HandleBloc on RideConfirmationBloc {
  Future<void> _onInitial(
      InitialEvent event, Emitter<RideConfirmationState> emit) async {}

  Future<void> _onCancelTripPressed(
      CancelTripPressed event, Emitter<RideConfirmationState> emit) async {
    // final result = await router.push<DriverTripStatusType>(CancelTripRoute());
    // print('TRIP_TYPE: $result');

    // if (result != null) {
    //   // router.pop<DriverTripStatusType>(result);
    // }
  }

  Future<void> _onContactCustomerPressed(ContactCustomerPressed event,
      Emitter<RideConfirmationState> emit) async {}

  Future<void> _onSendMessageToBookerPressed(SendMessageToBookerPressed event,
      Emitter<RideConfirmationState> emit) async {}
}
