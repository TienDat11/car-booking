part of 'reset_password_screen.dart';

mixin ResetPasswordScreenMixin on State<ResetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late ResetPasswordBloc _bloc;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<ResetPasswordBloc>();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _bloc.close();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    _bloc.add(ResetPasswordEvent.submitResetPassword(ForgotPasswordResetBody(
        phone: widget.phoneNumber,
        otp: widget.otp,
        newPassword: _confirmPasswordController.text)));
  }
}
