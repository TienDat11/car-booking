// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';

typedef AppBlocWidgetBuilder = Widget Function(
  BuildContext context,
  bool isLoading,
);

class AppBlocBuilder<B extends BaseBloc<BaseEvent, BaseState>>
    extends StatelessWidget {
  final B bloc;
  final AppBlocWidgetBuilder builder;

  const AppBlocBuilder({
    super.key,
    required this.bloc,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: BlocSelector<B, BaseState, bool>(
        selector: (state) => state.isLoading,
        builder: (context, isLoading) => builder(context, isLoading),
      ),
    );
  }
}
