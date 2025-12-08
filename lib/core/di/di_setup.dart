import 'package:carbooking/core/socket/socket_manager.dart';
import 'package:carbooking/core/socket/socket_token_provider.dart';
import 'package:carbooking/data/data-source/chat_socket_ds.dart';
import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/data/data-source/goong_ds.dart';
import 'package:carbooking/data/data-source/noti_socket_ds.dart';
import 'package:carbooking/data/data-source/trip_socket_ds.dart';
import 'package:carbooking/data/repositories/chat_repository_impl.dart';
import 'package:carbooking/data/repositories/chat_socket_repository_impl.dart';
import 'package:carbooking/data/repositories/contact_repository_impl.dart';
import 'package:carbooking/data/repositories/location_repository_impl.dart';
import 'package:carbooking/data/repositories/goong_repository_impl.dart';
import 'package:carbooking/data/repositories/noti_socket_repository_impl.dart';
import 'package:carbooking/data/repositories/payment_info_repository_impl.dart';
import 'package:carbooking/data/repositories/subscriptions_repository_impl.dart';
import 'package:carbooking/data/repositories/trip_socket_repository_impl.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:carbooking/domain/repositories/contact_zalo_repository.dart';
import 'package:carbooking/domain/repositories/location_repository.dart';
import 'package:carbooking/domain/repositories/goong_repository.dart';
import 'package:carbooking/domain/repositories/noti_socket_repository.dart';
import 'package:carbooking/domain/repositories/payment_info_repository.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';
import 'package:carbooking/domain/usecases/chat/create_chat_usecase.dart';
import 'package:carbooking/domain/usecases/chat/get_list_chat_rooms_usecase.dart';
import 'package:carbooking/domain/usecases/chat/get_list_chat_usecase.dart';
import 'package:carbooking/domain/usecases/chat/join_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/leave_chat_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_get_address_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_message_coming.dart';
import 'package:carbooking/domain/usecases/chat/observe_new_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/send_file_message_usecase.dart';
import 'package:carbooking/domain/usecases/chat/send_message_usecase.dart';
import 'package:carbooking/domain/usecases/chat/socket_all_messages_usecase.dart';
import 'package:carbooking/domain/usecases/chat/upload_file_usecase.dart';
import 'package:carbooking/domain/usecases/contact-zalo/contact_zalo_usecase.dart';
import 'package:carbooking/domain/usecases/location/get_current_position_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_autocomplete_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_place_detail_usecase.dart';
import 'package:carbooking/domain/usecases/goong/fetch_goong_reverse_geocode_usecase.dart';
import 'package:carbooking/domain/usecases/notification/notification_on_reload_data.dart';
import 'package:carbooking/domain/usecases/notification/observe_notification_usecase.dart';
import 'package:carbooking/domain/usecases/notification/show_user_notifi_usecase.dart';
import 'package:carbooking/domain/usecases/payment-info/payment_info_usecase.dart';

import 'package:carbooking/domain/usecases/socket/get_socket_id_usecase.dart';
import 'package:carbooking/domain/usecases/socket/observe_socket_errors.dart';
import 'package:carbooking/domain/usecases/subscription/auto_renewal_subscription_usecase.dart';
import 'package:carbooking/domain/usecases/subscription/check_renew_status_usecase.dart';

import 'package:carbooking/domain/usecases/subscription/get_subscription_prices_usecase.dart';
import 'package:carbooking/domain/usecases/subscription/renew_activity_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/cancel_trip_deposit.dart';
import 'package:carbooking/domain/usecases/trip-deposit/get_current_trip.dart';
import 'package:carbooking/domain/usecases/trip-deposit/get_list_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_current_trip_deposit.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_trip_deposit.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_trip_deposit_popup.dart';
import 'package:carbooking/domain/usecases/trip-deposit/observe_trip_deposit_reminder_popup.dart';
import 'package:carbooking/domain/usecases/trip-deposit/show_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/skip_trip_deposit_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/update_trip_status.dart';
import 'package:carbooking/domain/usecases/trip-history/get_booking_activity_history.dart';
import 'package:carbooking/domain/usecases/trip-history/get_schedule_rides_usecase.dart';
import 'package:carbooking/domain/usecases/trip-history/get_trip_detail_usecase.dart';
import 'package:carbooking/domain/usecases/trip-history/set_chat_room_id_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_current_trip.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_current_trip_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/get_trip_instants_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_current_trip_instant.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_trip_instant_popup.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_trip_popup_closed.dart';
import 'package:carbooking/domain/usecases/trip_instant/observe_user_location.dart';
import 'package:carbooking/domain/usecases/trip_instant/skip_trip_instant_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_trip_status_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/update_user_location_usecase.dart';
import 'package:carbooking/domain/usecases/user/delete_account_usecase.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:carbooking/domain/usecases/user/get_username_by_phone_usecase.dart';
import 'package:carbooking/domain/usecases/user/patch_account_profile_usecase.dart';
import 'package:carbooking/domain/usecases/user/update_is_online_user_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_history_detail_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/transfer_usecase.dart';
import 'package:carbooking/features/auth/presentation/register-driver-license/bloc/register_driver_license_bloc.dart';
import 'package:carbooking/features/chat/presentation/chat-detail/bloc/chat_detail_bloc.dart';
import 'package:carbooking/features/chat/presentation/chat-list/bloc/chat_list_bloc.dart';
import 'package:carbooking/features/common/car-booking/bloc/car_booking_bloc.dart';
import 'package:carbooking/features/common/map/bloc/map_bloc.dart';
import 'package:carbooking/features/common/notification/bloc/notification_bloc.dart';
import 'package:carbooking/features/common/ride-booked-deposit/bloc/ride_booked_deposit_bloc.dart';
import 'package:carbooking/features/common/ride-cancelation/bloc/ride_cancelation_bloc.dart';
import 'package:carbooking/features/common/ride-point-detail/bloc/ride_point_detail_bloc.dart';
import 'package:carbooking/features/common/ride-point-transfer/bloc/ride_point_transfer_bloc.dart';
import 'package:carbooking/features/driver/accept-trip/bloc/accept_trip_bloc.dart';
import 'package:carbooking/features/driver/available-deposit-trip/bloc/available_deposit_trip_bloc.dart';
import 'package:carbooking/features/driver/ride-on-going/bloc/ride_on_going_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/utils/permission_utils.dart';

// Repositories
import 'package:carbooking/data/repositories/auth_repository_impl.dart';
import 'package:carbooking/data/repositories/firebase_repository_impl.dart';
import 'package:carbooking/data/repositories/storage_repository_impl.dart';
import 'package:carbooking/data/repositories/trip_repository_impl.dart';
import 'package:carbooking/data/repositories/user_repository_impl.dart';
import 'package:carbooking/data/repositories/wallet_repository_impl.dart';

import 'package:carbooking/domain/repositories/auth_repository.dart';
import 'package:carbooking/domain/repositories/firebase_repository.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';
import 'package:carbooking/domain/repositories/ride_points_repository.dart';

// UseCases
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:carbooking/domain/usecases/auth/logout_usecase.dart';
import 'package:carbooking/domain/usecases/storage/clear_storage_usecase.dart';
import 'package:carbooking/domain/usecases/storage/storage_usecase.dart';
import 'package:carbooking/domain/usecases/firebase/get_device_token_usecase.dart';
import 'package:carbooking/domain/usecases/user/change_password_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/with_draw_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/deposit_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_history_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/car_booking_airport_usecase.dart';
import 'package:carbooking/domain/usecases/trip_instant/car_booking_now_usecase.dart';
import 'package:carbooking/domain/usecases/trip-deposit/booking_tour_usecase.dart';

// UI / Bloc
import 'package:carbooking/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:carbooking/features/auth/presentation/register/bloc/register_bloc.dart';
import 'package:carbooking/features/auth/presentation/forgot-password/bloc/forgot_password_bloc.dart';
import 'package:carbooking/features/auth/presentation/otp-confirm/bloc/otp_confirm_bloc.dart';
import 'package:carbooking/features/auth/presentation/reset-password/bloc/reset_password_bloc.dart';
import 'package:carbooking/features/common/account-delete/bloc/account_delete_bloc.dart';
import 'package:carbooking/features/common/account/bloc/account_bloc.dart';
import 'package:carbooking/features/common/account-profile/bloc/account_profile_bloc.dart';
import 'package:carbooking/features/common/change-password/bloc/change_password_bloc.dart';
import 'package:carbooking/features/common/role-selection/bloc/role_selection_bloc.dart';
import 'package:carbooking/features/common/welcome/bloc/welcome_bloc.dart';
import 'package:carbooking/features/common/ride-point/bloc/ride_point_bloc.dart';
import 'package:carbooking/features/common/ride-point-transfer-confirm/bloc/ride_point_transfer_confirm_bloc.dart';
import 'package:carbooking/features/common/ride-point-withdraw/bloc/ride_point_withdraw_bloc.dart';
import 'package:carbooking/features/driver/upcoming-ride-detail/bloc/upcoming_ride_detail_bloc.dart';
import 'package:flutter/cupertino.dart';

import 'package:carbooking/features/common/activity-history/bloc/activity_history_bloc.dart';
import 'package:carbooking/features/common/activity-trip-detail/bloc/activity_trip_detail_bloc.dart';

import 'package:carbooking/features/driver/cancel-trip/bloc/cancel_trip_bloc.dart';
import 'package:carbooking/features/driver/ride-confirmation/bloc/ride_confirmation_bloc.dart';
import 'package:carbooking/features/driver/ride-point-add/bloc/ride_point_add_bloc.dart';
import 'package:carbooking/features/driver/ride-point-add-comfirm/bloc/ride_point_add_comfirm_bloc.dart';
import 'package:carbooking/features/common/driver-finding/bloc/driver_finding_bloc.dart';
import 'package:carbooking/features/common/driver-found/bloc/driver_found_bloc.dart';
import 'package:carbooking/features/common/renew-driver-activity/bloc/renew_driver_activity_bloc.dart';
import 'package:carbooking/features/common/account-profile-edit/bloc/account_profile_edit_bloc.dart';

// Partials
part 'locator/data_locator.dart';
part 'locator/domain_locator.dart';
part 'locator/feature_locator.dart';
part 'locator/router_locator.dart';

/// Global DI instance
final di = GetIt.instance;

/// Setup all dependencies
Future<void> setupLocator() async {
  await setupDataLocator();
  setupDomainLocator();
  setupFeatureLocator();
  setupRouterLocator();
}
