part of 'ride_point_transfer_screen.dart';

mixin RidePointTransferScreenMixin on State<RidePointTransferScreen> {
  late GlobalKey<FormState> _formKey;
  late RidePointTransferBloc _bloc;
  late TextEditingController _receiverPhoneController;
  late TextEditingController _transferPointController;

  String _receiverName = '';

  @override
  void initState() {
    _bloc = di.get();
    _formKey = GlobalKey<FormState>();
    _receiverPhoneController = TextEditingController();
    _transferPointController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _receiverPhoneController.dispose();
    _transferPointController.dispose();
    super.dispose();
  }

  /// Khi bấm nút Tiếp tục
  void onTapContinue(int point) {
    if (!_formKey.currentState!.validate()) return;

    if (_receiverName.isEmpty) {
      AppDialog.showError(context, messageError: 'Mã tài khoản không hợp lệ');
      return;
    }

    context.router.push(
      RidePointTransferConfirmRoute(
        transferBody: TransferBody(
          phone: _receiverPhoneController.text.trim(),
          nameAccept: _receiverName,
          point: _transferPointController.text.trim().isEmpty
              ? 0
              : int.parse(_transferPointController.text.trim()),
        ),
        point: point,
      ),
    );
  }
}
