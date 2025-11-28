part of 'forgot_password_screen.dart';

mixin ForgotPasswordScreenMixin on State<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneNumberController;
  late ForgotPasswordBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<ForgotPasswordBloc>();
    _phoneNumberController = TextEditingController();
  }

  @override
  void dispose() {
    _bloc.close();
    _phoneNumberController.dispose();
    super.dispose();
  }

  void onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final phone = _phoneNumberController.text.trim();
    _bloc.add(
      ForgotPasswordEvent.forgotPasswordRequested(
        request: ForgotPasswordRequestBody(phone: phone),
      ),
    );
  }

  void onRegisterNow() => context.router.push(RegisterRoute());
}
