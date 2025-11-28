part of 'ride_point_transfer_confirm_screen.dart';

mixin RidePointTransferConfirmScreenMixin
    on State<RidePointTransferConfirmScreen> {
  late RidePointTransferConfirmBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<RidePointTransferConfirmBloc>();
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void onTapConfirm() {
    if (widget.transferBody == null) return;
    _bloc.add(
        RidePointTransferConfirmEvent.confirmTransfer(widget.transferBody!));
  }
}
