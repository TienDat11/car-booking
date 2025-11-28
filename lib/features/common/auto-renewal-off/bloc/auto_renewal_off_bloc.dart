import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auto_renewal_off_event.dart';
part 'auto_renewal_off_state.dart';
part 'auto_renewal_off_bloc.freezed.dart';

class AutoRenewalOffBloc extends BaseBloc<AutoRenewalOffEvent, AutoRenewalOffState> {
  AutoRenewalOffBloc() : super(AutoRenewalOffState()) {
    on<AutoRenewalOffEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
