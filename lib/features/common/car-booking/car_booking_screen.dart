import 'package:carbooking/domain/enums/trip_scope.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:carbooking/features/common/car-booking/widgets/form/airport_booking_form.dart';
import 'package:carbooking/features/common/car-booking/widgets/form/instant_booking_form.dart';
import 'package:carbooking/features/common/car-booking/widgets/form/tour_booking_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/loading_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/tabbar/custom_tab_bar.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';

@RoutePage()
class CarBookingScreen extends StatefulWidget {
  const CarBookingScreen({super.key});

  @override
  State<CarBookingScreen> createState() => _CarBookingScreenState();
}

class _CarBookingScreenState extends State<CarBookingScreen>
    with TickerProviderStateMixin {
  late final CarBookingBloc _bloc;
  late final TabController _tabController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dateStartController;
  late final TextEditingController _timePickupController;
  late final TextEditingController _provinceController;
  late final TextEditingController _customerPriceController;
  late final TextEditingController _commissionPriceController;
  late final TextEditingController _returnDateController;

  @override
  void initState() {
    super.initState();
    _bloc = di.get();
    _tabController = TabController(length: 3, vsync: this);
    _phoneController = TextEditingController();
    _dateStartController = TextEditingController();
    _timePickupController = TextEditingController();
    _provinceController = TextEditingController();
    _customerPriceController = TextEditingController();
    _commissionPriceController = TextEditingController();
    _returnDateController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const CarBookingEvent.initial());
    });
  }

  @override
  void dispose() {
    _bloc.close();
    _tabController.dispose();
    _phoneController.dispose();
    _dateStartController.dispose();
    _timePickupController.dispose();
    _provinceController.dispose();
    _customerPriceController.dispose();
    _commissionPriceController.dispose();
    _returnDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: _buildAppbar(),
      body: BlocListener<CarBookingBloc, CarBookingState>(
        listenWhen: (previous, current) =>
            previous.isBookingSuccess != current.isBookingSuccess,
        listener: (BuildContext context, state) {
          if (state.isBookingSuccess == true) {
            _phoneController.clear();
            _dateStartController.clear();
            _timePickupController.clear();
            _provinceController.text = state.currentProvince ?? '';
            _customerPriceController.clear();
            _commissionPriceController.clear();
            _returnDateController.clear();
          }
        },
        child: Column(
          children: [
            CustomTabBar(
              tabController: _tabController,
              tabTitle: const [
                'Đặt xe đi ngay',
                'Đặt xe sân bay',
                'Đặt xe theo tour'
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  InstantBookingForm(
                    bloc: _bloc,
                    phoneController: _phoneController,
                  ),
                  AirportBookingForm(
                    bloc: _bloc,
                    phoneController: _phoneController,
                    dateStartController: _dateStartController,
                    timePickupController: _timePickupController,
                    customerPriceController: _customerPriceController,
                    commissionPriceController: _commissionPriceController,
                  ),
                  TourBookingForm(
                    bloc: _bloc,
                    provinceController: _provinceController,
                    timePickupController: _timePickupController,
                    dateStartController: _dateStartController,
                    returnDateController: _returnDateController,
                    phoneController: _phoneController,
                    customerPriceController: _customerPriceController,
                    commissionController: _commissionPriceController,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSize _buildAppbar() {
    return PreferredSize(
        preferredSize: const Size.fromHeight(200),
        child: BlocSelector<CarBookingBloc, CarBookingState,
            (UserEntity?, String?)>(
          selector: (CarBookingState state) {
            return (state.user, state.currentProvince);
          },
          builder: (BuildContext context, state) {
            final user = state.$1;
            final province = state.$2;
            return CustomAppbar(
              title: 'Xin chào, ${user?.fullName ?? ''}',
              subTitle: 'Cùng Connect kiếm thu nhập nhé!',
              location: province ?? 'Vị trí chưa xác định',
              showNotification: true,
              hasUnread: true,
            );
          },
        ));
  }
}
