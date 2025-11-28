part of 'ride_point_add_screen.dart';

mixin RidePointAddScreenMixin on State<RidePointAddScreen> {
  late RidePointAddBloc _bloc;

  late TextEditingController _pointController;

  late GlobalKey<FormState> _formKey;

  @override
  void initState() {
    _bloc = di.get<RidePointAddBloc>();
    _pointController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    super.initState();
  }

  void onSubmit() {
    if (_formKey.currentState!.validate()) {
      context.router.push(
        RidePointAddComfirmRoute(
          point: int.parse(_pointController.text),
        ),
      );
    }
  }

  @override
  void dispose() {
    _bloc.close();
    _pointController.dispose();
    super.dispose();
  }
}
