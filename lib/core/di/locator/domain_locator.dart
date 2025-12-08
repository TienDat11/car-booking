part of '../di_setup.dart';

void setupDomainLocator() {
  // Auth UseCases
  di.registerFactory(() => RegisterUseCase(authRepository: di.get()));
  di.registerFactory(() => LoginUseCase(
        authRepository: di.get(),
        storageRepository: di.get(),
      ));
  di.registerFactory(
      () => ForgotPasswordRequestUseCase(authRepository: di.get()));
  di.registerFactory(
      () => ForgotPasswordVerifyUseCase(authRepository: di.get()));
  di.registerFactory(
      () => ForgotPasswordResetUseCase(authRepository: di.get()));
  di.registerFactory(() => LogoutUsecase(
        storageRepository: di.get(),
        socketManager: di.get(),
        authRepository: di.get(),
      ));

  // Device & Token UseCases
  di.registerFactory(() => GetDeviceTokenUsecase(firebaseRepository: di.get()));
  di.registerFactory(() => SetUserTypeUseCase(storageRepository: di.get()));
  di.registerFactory(() => GetAccessTokenUseCase(storageRepository: di.get()));
  di.registerFactory(() => SetAccessTokenUseCase(repository: di.get()));
  di.registerFactory(() => GetRefreshTokenUseCase(repository: di.get()));
  di.registerFactory(() => SetRefreshTokenUseCase(repository: di.get()));

  // User UseCases
  di.registerFactory(() => ChangePasswordUsecase(userRepository: di.get()));
  di.registerFactory(() => GetAccountProfileUsecase(userRepository: di.get()));
  di.registerFactory(
      () => PatchAccountProfileUsecase(userRepository: di.get()));
  di.registerFactory(
      () => DeleteAccountUsecase(userRepository: di.get<UserRepository>()));
  di.registerFactory(() =>
      ClearStorageUsecase(storageRepository: di.get<StorageRepository>()));
  di.registerFactory(() =>
      GetUsernameByPhoneUsecase(userRepository: di.get<UserRepository>()));

  // Wallet UseCases
  di.registerFactory(() => GetWalletInfoUsecase(walletRepository: di.get()));
  di.registerFactory(() => WithDrawUsecase(walletRepository: di.get()));
  di.registerFactory(() => DepositUsecase(walletRepository: di.get()));
  di.registerFactory(() => TransferUsecase(walletRepository: di.get()));
  di.registerFactory(
      () => GetWalletHistoryUsecase(walletHistoryRepository: di.get()));
  di.registerFactory(() => GetWalletHistoryDetailUsecase(di.get()));

  // Trip Booking UseCases
  di.registerFactory(() => CarBookingAirportUsecase(tripRepository: di.get()));
  di.registerFactory(() => CarBookingInstantUsecase(tripRepository: di.get()));
  di.registerFactory(() => CarBookingTourUsecase(tripRepository: di.get()));
  di.registerFactory(() => GetScheduleRidesUsecase(tripRepository: di.get()));
  di.registerFactory(() => GetBookingHistoryUsecase(tripRepository: di.get()));
  di.registerFactory(() => SetChatRoomIdUsecase(di()));

  // ===== Socket UseCases =====
  // Trip Deposit
  di.registerFactory(() => UpdateTripDepositStatus(di()));
  di.registerFactory(() => CancelTripDepositUsecase(di()));
  di.registerFactory(() => ShowTripDepositUsecase(di()));
  di.registerFactory(() => SkipTripDepositUsecase(di()));
  di.registerFactory(() => GetCurrentTripDeposit(di()));
  di.registerFactory(() => ObserveTripDepositUsecase(di()));
  di.registerFactory(() => ObserveTripDepositPopup(di()));
  di.registerFactory(() => ObserveTripDepositReminderPopup(di()));
  di.registerFactory(() => ObserveCurrentTripDeposit(di()));
  di.registerFactory(() => GetListTripDepositUsecase(di()));

  // Trip Instant
  di.registerFactory(() => UpdateTripStatusUsecase(di()));
  di.registerFactory(() => GetCurrentTripInstant(di()));
  di.registerFactory(() => SkipTripInstantUsecase(di()));
  di.registerFactory(() => UpdateUserLocationUsecase(di()));
  di.registerFactory(() => ObserveTripInstantPopup(di()));
  di.registerFactory(() => ObserveCurrentTripInstant(di()));
  di.registerFactory(() => ObserveUserLocation(di()));
  di.registerFactory(() => GetTripDetailUsecase(di()));
  di.registerFactory(() => GetCurrentTripUsecase(di.get()));
  di.registerFactory(() => ObserveTripPopupClosed(di()));

  // Error Handling UseCases
  di.registerFactory(() => ObserveSocketErrors(di()));

  // Map UseCase

  // Subscriptions
  di.registerFactory(
      () => RenewActivityUsecase(subscriptionRepository: di.get()));
  di.registerFactory(
      () => GetSubscriptionPricesUsecase(subscriptionRepository: di.get()));
  di.registerFactory(
      () => AutoRenewalSubscriptionUsecase(subscriptionRepository: di.get()));
  di.registerFactory(
      () => CheckRenewStatusUsecase(subscriptionRepository: di.get()));
  
  // Location & Goong
  di.registerFactory(() => GetCurrentPositionUsecase(di.get()));
  di.registerFactory(() => FetchGoongAutocompleteUsecase(di.get(), di.get()));
  di.registerFactory(() => FetchGoongPlaceDetailUsecase(di.get()));
  di.registerFactory(() => FetchGoongReverseGeocodeUsecase(di.get()));

  // chat
  di.registerFactory(() => GetListChatRoomsUsecase(chatRepository: di.get()));
  di.registerFactory(() => ObserveMessageComing(di()));
  di.registerFactory(() => GetListChatUsecase(chatRepository: di.get()));
  di.registerFactory(() => SendMessageUsecase(di()));
  di.registerFactory(() => SendFileMessageUsecase(di()));
  di.registerFactory(() => UploadFileUsecase(chatRepository: di.get()));
  di.registerFactory(() => JoinRoomUsecase(di()));
  di.registerFactory(() => LeaveChatRoomUsecase(di()));
  di.registerFactory(() => GetSocketIdUsecase(di()));
  di.registerFactory(() => CreateChatUsecase(di()));
  di.registerFactory(() => SocketAllMessagesUsecase(di()));
  di.registerFactory(() => ObserveNewRoomUsecase(di()));
  di.registerFactory(() => ObserveGetAddressUsecase(di()));

  //notifi
  di.registerFactory(() => ShowUserNotifiUsecase(di.get()));
  di.registerFactory(() => ObserveNotificationUsecase(di.get()));
  di.registerFactory(() => OnReloadDataUsecase(di.get()));

  di.registerFactory(() => UpdateIsOnlineUserUsecase(di.get()));

  //payment info
  di.registerFactory(() => PaymentInfoUsecase(di.get()));

  //contact zalo
  di.registerFactory(() => ContactZaloUsecase(di.get()));
}
