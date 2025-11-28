part of 'register_screen.dart';

mixin RegisterScreenMixin on State<RegisterScreen> {
  late RegisterBloc _bloc;
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _passwordController;
  late TextEditingController _licensePlateController;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<RegisterBloc>();
    _nameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _passwordController = TextEditingController();
    _licensePlateController = TextEditingController();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const RegisterEvent.initial());
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneNumberController.dispose();
    _passwordController.dispose();
    _licensePlateController.dispose();
    _bloc.close();
    super.dispose();
  }

  void routerStep2() {
    if (!mounted) return;
    context.router.push(const RegisterDriverLicenseRoute());
  }

  void onRegister() {
    if (!_formKey.currentState!.validate()) return;

    final isDriver = context.isDriver;
    final state = _bloc.state;

    final request = RegisterBody(
      phone: _phoneNumberController.text.trim(),
      password: _passwordController.text.trim(),
      fullName: _nameController.text.trim(),
      userType: context.getUserType.value,
      licensePlate: isDriver ? _licensePlateController.text.trim() : null,
      vehicleBrand: isDriver ? state.selectedVehicleBrand : null,
      vehicleColor: isDriver ? state.selectedVehicleColor : null,
      vehicleType: isDriver ? state.selectedVehicleType?.value : null,
    );

    _bloc.add(RegisterEvent.registerRequestEvent(request));
  }

  void onGoToLogin() {
    context.router.push(LoginRoute());
  }

  void onVehicleTypeChanged(VehicleType type) {
    _bloc.add(RegisterEvent.vehicleTypeChanged(type));
  }

  void onVehicleBrandChanged(String brand) {
    _bloc.add(RegisterEvent.vehicleBrandChanged(brand));
  }

  void onVehicleColorChanged(String color) {
    _bloc.add(RegisterEvent.vehicleColorChanged(color));
  }
}

List<String> carBrands = [
  // Nhật Bản
  'Toyota',
  'Honda',
  'Nissan',
  'Mazda',
  'Suzuki',
  'Mitsubishi',
  'Subaru',
  'Lexus',
  'Daihatsu',
  'Isuzu',
  'Acura',

  // Hàn Quốc
  'Hyundai',
  'Kia',
  'Genesis',
  'SsangYong',

  // Mỹ
  'Ford',
  'Chevrolet',
  'Tesla',
  'Dodge',
  'Chrysler',
  'Jeep',
  'GMC',
  'Buick',
  'Cadillac',
  'Lincoln',
  'Ram',

  // Đức
  'Volkswagen',
  'Mercedes-Benz',
  'BMW',
  'Audi',
  'Porsche',
  'Opel',
  'Maybach',
  'Smart',

  // Anh Quốc
  'Mini',
  'Land Rover',
  'Jaguar',
  'Aston Martin',
  'Rolls-Royce',
  'Bentley',
  'McLaren',
  'Lotus',

  // Ý
  'Fiat',
  'Alfa Romeo',
  'Lancia',
  'Ferrari',
  'Lamborghini',
  'Maserati',
  'Pagani',

  // Pháp
  'Peugeot',
  'Renault',
  'Citroën',
  'DS Automobiles',

  // Trung Quốc
  'VinFast',
  'BYD',
  'Geely',
  'Changan',
  'Chery',
  'Great Wall',
  'Haval',
  'XPeng',
  'Nio',
  'Wuling',
  'Leapmotor',
  'Baojun',
  'Aiways',
  'Lynk & Co',

  // Ấn Độ
  'Tata',
  'Mahindra',
  'Maruti Suzuki',

  // Nga
  'Lada',
  'GAZ',

  // Thụy Điển
  'Volvo',
  'Koenigsegg',
  'Polestar',

  // Séc
  'Skoda',

  // Malaysia
  'Proton',
  'Perodua',

  // Úc
  'Holden',

  // Khác
  'Saab',
  'Scion',
  'Rivian',
  'Lucid',
  'DeLorean',
  'Dacia',
];
List<String> carColors = [
  'Trắng',
  'Đen',
  'Bạc',
  'Xám',
  'Đỏ',
  'Xanh dương',
  'Xanh lá',
  'Vàng',
  'Cam',
  'Nâu',
  'Tím',
  'Hồng',
  'Be',
  'Ghi',
  'Xanh ngọc',
  'Xanh than',
  'Xanh rêu',
  'Rượu vang',
  'Xanh pastel',
  'Titan',
];
