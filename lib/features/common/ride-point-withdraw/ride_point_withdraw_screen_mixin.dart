part of 'ride_point_withdraw_screen.dart';

mixin RidePointWithdrawScreenMixin on State<RidePointWithdrawScreen> {
  late GlobalKey<FormState> _formKey;
  late RidePointWithdrawBloc _bloc;

  late TextEditingController _pointController;
  late TextEditingController _accountNumberController;
  late TextEditingController _bankNameController;

  @override
  void initState() {
    _bloc = di.get<RidePointWithdrawBloc>();
    _formKey = GlobalKey<FormState>();
    _pointController = TextEditingController();
    _accountNumberController = TextEditingController();
    _bankNameController = TextEditingController();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RidePointWithdrawEvent.initial());
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    _formKey.currentState?.dispose();
    _pointController.dispose();
    _accountNumberController.dispose();
    _bankNameController.dispose();
    super.dispose();
  }

  void onTapWithDraw() {
    if (!_formKey.currentState!.validate()) return;
    final withDrawBody = WithDrawBody(
        point: int.parse(_pointController.text.trim()),
        receiverAccountNumber: _accountNumberController.text.trim(),
        receiverBankName: _bankNameController.text.trim());
    _bloc.add(RidePointWithdrawEvent.withdrawPoints(withDrawBody));
  }
}
