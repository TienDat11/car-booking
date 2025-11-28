part of 'otp_confirm_screen.dart';

mixin OtpConfirmScreenMixin on State<OtpConfirmScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late OtpConfirmBloc _bloc;
  late TextEditingController _otpController;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<OtpConfirmBloc>();
    _otpController = TextEditingController();
  }

  @override
  void dispose() {
    _bloc.close();
    _otpController.dispose();
    super.dispose();
  }

  void onSubmitOtp() {
    if (!_formKey.currentState!.validate()) return;
    _bloc.add(OtpConfirmEvent.submitVerifyOtp(
        ForgotPasswordVerifyBody(otp: _otpController.text.trim())));
  }
}
