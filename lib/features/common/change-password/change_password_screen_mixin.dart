part of 'change_password_screen.dart';

mixin ChangePasswordScreenMixin on State<ChangePasswordScreen> {
  late ChangePasswordBloc _bloc;
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _oldPasswordController;
  late TextEditingController _newPasswordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    _bloc = di.get<ChangePasswordBloc>();
    _oldPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const ChangePasswordEvent.initial());
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void onForgotPassword() {
    context.router.push(const ForgotPasswordRoute());
  }

  void onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final body = ChangePasswordBody(
      confirmPassword: _confirmPasswordController.text,
      oldPassword: _oldPasswordController.text,
      newPassword: _newPasswordController.text,
    );
    _bloc.add(ChangePasswordEvent.submit(body));
  }
}
