// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class BaseBloc<BaseEvent, BaseState>
    extends Bloc<BaseEvent, BaseState> {
  BaseBloc(super.initialState);
}
