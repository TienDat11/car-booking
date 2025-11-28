part of 'renew_driver_activity_screen.dart';

mixin RenewDriverActivityScreenMixin on State<RenewDriverActivityScreen> {
  late RenewDriverActivityBloc _bloc;
  @override
  void initState() {
    _bloc = di.get<RenewDriverActivityBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RenewDriverActivityEvent.initial());
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void onTapDepositPoint(int point) {
    context.router.push(RidePointAddRoute(point: point));
  }

  void onTapRenewActivity() {
    final state = _bloc.state;

    final selectedType = SubscriptionType.values[state.selectedPackageIndex];

    final renewBody = RenewActivityBody(
      autoRenewal: state.isAutoRenew,
      type: selectedType
          .toValue(),
    );

    _bloc.add(RenewDriverActivityEvent.onRenewActivity(renewBody));
  }
}
