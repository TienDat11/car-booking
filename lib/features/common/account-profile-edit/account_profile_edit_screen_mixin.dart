part of 'account_profile_edit_screen.dart';

mixin AccountProfileEditScreenMixin on State<AccountProfileEditScreen> {
  late AccountProfileEditBloc _bloc;
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _licensePlateController;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<AccountProfileEditBloc>();
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _licensePlateController = TextEditingController();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AccountProfileEditEvent.initial());
    });
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _licensePlateController.dispose();
    _bloc.close();
    super.dispose();
  }

  void onSubmitEditRequest() {
    if (!_formKey.currentState!.validate()) return;

    final state = _bloc.state;

    final body = UpdateAccountProfileBody(
      fullName: _fullNameController.text.trim(),
      licensePlate:
          context.isDriver ? _licensePlateController.text.trim() : null,
      vehicleBrand: context.isDriver ? state.selectedVehicleBrand : null,
      vehicleColor: context.isDriver ? state.selectedVehicleColor : null,
      vehicleType: context.isDriver ? state.selectedVehicleType.value : null,
    );

    _bloc.add(AccountProfileEditEvent.submit(body));
  }

  void editSuccess() {
    context.router.pop(true);
  }

  void onVehicleTypeChanged(VehicleType type) {
    _bloc.add(AccountProfileEditEvent.vehicleTypeChanged(type));
  }

  void onVehicleBrandChanged(String brand) {
    _bloc.add(AccountProfileEditEvent.vehicleBrandChanged(brand));
  }

  void onVehicleColorChanged(String color) {
    _bloc.add(AccountProfileEditEvent.vehicleColorChanged(color));
  }
}
