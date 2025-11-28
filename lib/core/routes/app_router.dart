// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/auth/presentation/forgot-password/forgot_password_screen.dart';

@AutoRouterConfig(replaceInRouteName: "Screen|Page,Route")
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const MaterialRouteType();

  @override
  List<AutoRoute> get routes => [
        _buildAutoRouter(
          page: MainRoute.page,
          path: '/main',
          children: [
            _buildAutoRouter(page: CarBookingRoute.page, path: 'car-booking'),
            _buildAutoRouter(page: RidePointRoute.page, path: 'ride-point'),
            _buildAutoRouter(
                page: ActivityHistoryRoute.page, path: 'activity-history'),
            _buildAutoRouter(page: AccountRoute.page, path: 'account'),
            _buildAutoRouter(page: AcceptTripRoute.page, path: 'accept-trip'),
          ],
        ),

        _buildAutoRouter(page: WelcomeRoute.page, path: '/', initial: true),
        _buildAutoRouter(
            page: RoleSelectionRoute.page, path: '/role-selection'),
        _buildAutoRouter(
            page: RegisterSuccessRoute.page, path: '/register-success'),
        //map
        _buildAutoRouter(page: MapRoute.page, path: '/map'),

        //auth
        _buildAutoRouter(page: LoginRoute.page, path: '/login'),
        _buildAutoRouter(page: RegisterRoute.page, path: '/register'),
        _buildAutoRouter(
            page: ForgotPasswordRoute.page, path: '/forgot-password'),
        _buildAutoRouter(page: OtpConfirmRoute.page, path: '/otp-confirm'),
        _buildAutoRouter(
            page: ResetPasswordRoute.page, path: '/reset-password'),
        _buildAutoRouter(
            page: RegisterDriverLicenseRoute.page,
            path: '/register-driver-license'),
        //Account
        _buildAutoRouter(
            page: AccountProfileRoute.page, path: '/account-profile'),
        _buildAutoRouter(
            page: AccountProfileEditRoute.page, path: '/account-profile-edit'),
        _buildAutoRouter(
            page: AccountSecurityRoute.page, path: '/account-security'),
        _buildAutoRouter(
            page: AccountDeleteRoute.page, path: '/account-delete'),
        _buildAutoRouter(
            page: AccountDeleteSuccessRoute.page,
            path: '/account-delete-success'),
        _buildAutoRouter(
            page: ChangePasswordRoute.page, path: '/change-password'),
        _buildAutoRouter(
            page: ChangePasswordSuccessRoute.page,
            path: '/change-password-success'),
        _buildAutoRouter(page: ChatRoute.page, path: '/chat'),
        _buildAutoRouter(page: ChatDetailRoute.page, path: '/chat-detail'),
        _buildAutoRouter(page: FullImageRoute.page, path: '/full-image-route'),

        //ride point
        _buildAutoRouter(page: RidePointRoute.page, path: '/ride-point'),
        _buildAutoRouter(
            page: RidePointDetailRoute.page, path: '/ride-point-detail'),
        _buildAutoRouter(page: RidePointAddRoute.page, path: '/ride-point-add'),
        _buildAutoRouter(
            page: RidePointAddComfirmRoute.page,
            path: '/ride-point-add-confirm'),
        _buildAutoRouter(
            page: RidePointAddSuccessRoute.page,
            path: '/ride-point-add-success'),
        _buildAutoRouter(
            page: RidePointWithdrawRoute.page, path: '/ride-point-withdraw'),
        _buildAutoRouter(
            page: RidePointWithdrawSuccessRoute.page,
            path: '/ride-point-withdraw-success'),
        _buildAutoRouter(
            page: RidePointTransferRoute.page, path: '/ride-point-transfer'),
        _buildAutoRouter(
            page: RidePointTransferConfirmRoute.page,
            path: '/ride-point-transfer-confirm'),
        _buildAutoRouter(
            page: RidePointTransferSuccessRoute.page,
            path: '/ride-point-transfer-success'),
        _buildAutoRouter(
            page: ActivityTripDetailRoute.page,
            path: '/activity-trip-detail/:tripId'),

        _buildAutoRouter(
            page: ActivityHistoryRoute.page, path: '/activity-history'),

        //renew
        _buildAutoRouter(
            page: RenewDriverActivityRoute.page,
            path: '/renew-driver-activity'),
        _buildAutoRouter(
            page: RenewDriverActivitySuccessRoute.page,
            path: '/renew-driver-activity-success'),
        _buildAutoRouter(
            page: AutoRenewalOffRoute.page, path: '/auto-renewal-off'),
        //Booking car
        _buildAutoRouter(
            page: RideBookedDepositRoute.page, path: '/ride-booked-tour'),

        _buildAutoRouter(
            page: DriverFindingRoute.page, path: '/driver-finding'),
        _buildAutoRouter(page: DriverFoundRoute.page, path: '/driver-found'),
        _buildAutoRouter(
            page: RideCancelationRoute.page, path: '/ride-cancelation'),
        //accept trip
        _buildAutoRouter(page: RideOnGoingRoute.page, path: '/ride-on-going'),
        _buildAutoRouter(
            page: RideOnCompletedRoute.page, path: '/ride-on-completed'),
        _buildAutoRouter(page: CancelTripRoute.page, path: '/cancel-trip'),
        _buildAutoRouter(
            page: RideConfirmationRoute.page, path: '/ride-confirmation'),
        _buildAutoRouter(
            page: UpcomingRideDetailRoute.page, path: '/upcoming-ride-detail'),

        //notification
        _buildAutoRouter(page: NotificationRoute.page, path: '/notification'),
        _buildAutoRouter(
            page: AvailableDepositTripRoute.page,
            path: '/available-deposit-trip'),
      ];

  CustomRoute<dynamic> _buildAutoRouter({
    required PageInfo page,
    String? path,
    List<AutoRoute> children = const [],
    bool initial = false,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
        transitionsBuilder,
  }) {
    return CustomRoute(
      page: page,
      path: path,
      initial: initial,
      children: children,
      transitionsBuilder: transitionsBuilder ?? TransitionsBuilders.slideLeft,
      durationInMilliseconds: 180,
      reverseDurationInMilliseconds: 180,
    );
  }

  @override
  List<AutoRouteGuard> get guards => [];
}
