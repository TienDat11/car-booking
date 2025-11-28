part of 'ride_point_add_comfirm_screen.dart';

mixin RidePointAddComfirmScreenMixin on State<RidePointAddComfirmScreen> {
  late RidePointAddComfirmBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<RidePointAddComfirmBloc>();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RidePointAddComfirmEvent.initial());
    });
    super.initState();
  }

  void onSubmit() {
    _bloc.add(
        RidePointAddComfirmEvent.confirm(DepositBody(point: widget.point)));
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }
}
