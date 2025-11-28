part of 'register_driver_license_screen.dart';

mixin RegisterDriverLicenseScreenMixin on State<RegisterDriverLicenseScreen> {
  late RegisterDriverLicenseBloc _bloc;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _bloc = di.get<RegisterDriverLicenseBloc>();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RegisterDriverLicenseEvent.initial());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void onRegister() {}
}
