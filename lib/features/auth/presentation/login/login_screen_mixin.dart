part of 'login_screen.dart';

mixin LoginScreenMixin on State<LoginScreen> {
  late TextEditingController _phoneNumberController;
  late TextEditingController _passwordController;
  late GlobalKey<FormState> _formKey;
  late LoginBloc _bloc;

  @override
  void initState() {
    super.initState();
    _phoneNumberController = TextEditingController();
    _passwordController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    _bloc = di.get<LoginBloc>();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(LoginEvent.initial());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    _phoneNumberController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void onLoginRequest() {
    if (_formKey.currentState!.validate()) {
      _bloc.add(LoginEvent.loginRequest(
        LoginBody(
          phone: _phoneNumberController.text.trim(),
          password: _passwordController.text,
        ),
      ));
    }
  }

  void onForgotPassword() {
    context.router.push(const ForgotPasswordRoute());
  }

  void onPushToRegister() {
    context.router.push(RegisterRoute());
  }
}
