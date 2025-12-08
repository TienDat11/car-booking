part of '../di_setup.dart';

void setupFeatureLocator() {
  // ========================
  // 1. AUTH BLOCS
  // ========================
  di.registerFactory(() => LoginBloc(
        router: di.get(),
        loginUseCase: di.get(),
        setAccessTokenUseCase: di.get(),
        setRefreshTokenUseCase: di.get(),
        getDeviceTokenUsecase: di.get(), contactZaloUsecase: di.get(),
      ));

  di.registerFactory(() => RegisterBloc(
        router: di.get(),
        registerUseCase: di.get(),
      ));

  di.registerFactory(() => ForgotPasswordBloc(
        router: di.get(),
        forgotPasswordRequestUseCase: di.get(),
      ));

  di.registerFactory(() => OtpConfirmBloc(
        router: di.get(),
        forgotPasswordVerifyUseCase: di.get(),
      ));

  di.registerFactory(() => ResetPasswordBloc(
        router: di.get(),
        forgotPasswordResetUseCase: di.get(),
      ));

  di.registerFactory(() => RoleSelectionBloc(
        setUserTypeUseCase: di.get(),
      ));

  di.registerFactory(() => WelcomeBloc(
        router: di.get(),
        accessTokenUseCase: di.get(),
      ));

  // ========================
  // 2. ACCOUNT BLOCS
  // ========================
  di.registerFactory(() => AccountBloc(
      getAccountProfileUsecase: di.get(),
      logoutUsecase: di.get(),
      router: di.get(),
      observeMessageComing: di.get<ObserveMessageComing>(),
      checkRenewStatusUsecase: di.get<CheckRenewStatusUsecase>(),
      getListChatRoomsUsecase: di.get<GetListChatRoomsUsecase>(),
      updateIsOnlineUserUsecase: di.get()));

  di.registerFactory(() => AccountProfileBloc(
        getAccountProfileUsecase: di.get(),
        autoRenewalSubscriptionUsecase:
            di.get<AutoRenewalSubscriptionUsecase>(),
        checkRenewStatusUsecase: di.get<CheckRenewStatusUsecase>(),
      ));

  di.registerFactory(() => AccountProfileEditBloc(
        patchAccountProfileUsecase: di.get(),
        getAccountProfileUsecase: di.get(),
      ));

  di.registerFactory(() => ChangePasswordBloc(
        router: di.get(),
        changePasswordUsecase: di.get(),
        clearStorageUsecase: di.get(),
      ));

  di.registerFactory(() => AccountDeleteBloc(
        deleteAccountUsecase: di.get<DeleteAccountUsecase>(),
        clearStorageUsecase: di.get<ClearStorageUsecase>(),
        router: di.get<AppRouter>(),
      ));
  di.registerFactory(() => RegisterDriverLicenseBloc());

  // ========================
  // 3. WALLET / RIDEPOINT BLOCS
  // ========================
  di.registerFactory(() => RidePointBloc(
        di.get(),
        di.get(),
        di.get(),
      ));

  di.registerFactory(() => RidePointWithdrawBloc(
        router: di.get(),
        withDrawUsecase: di.get(),
      ));

  di.registerFactory(() => RidePointTransferConfirmBloc(
        transferUsecase: di.get(),
        router: di.get(),
      ));

  di.registerFactory(() => RidePointAddBloc());

  di.registerFactory(() => RidePointAddComfirmBloc(
        depositUsecase: di.get(),
        router: di.get(),
        paymentInfoUsecase: di.get(),
      ));

  // ========================
  // 4. TRIP BOOKING BLOCS
  // ========================

  di.registerFactory(() => RideBookedDepositBloc(di.get(), di.get(), di.get()));
  di.registerFactory(() => RideCancelationBloc(di.get(), di.get()));

  // ========================
  // 5. TRIP CONTROL BLOCS
  // ========================
  di.registerFactory<AcceptTripBloc>(() => AcceptTripBloc(
      cancelTripDepositUsecase: di.get<CancelTripDepositUsecase>(),
      observeTripDepositReminderPopup:
          di.get<ObserveTripDepositReminderPopup>(),
      getCurrentTripInstant: di.get<GetCurrentTripInstant>(),
      getCurrentTripUsecase: di.get<GetCurrentTripUsecase>(),
      observeTripDepositUsecase: di.get(),
      updateIsOnlineUserUsecase: di.get(),
      onReloadDataUsecase: di.get(),
      fetchGoongReverseGeocodeUsecase: di.get<FetchGoongReverseGeocodeUsecase>(),
      updateUserLocationUsecase: di.get<UpdateUserLocationUsecase>(),
      observeSocketErrors: di.get<ObserveSocketErrors>(),
      observeCurrentTripInstant: di.get<ObserveCurrentTripInstant>(),
      router: di.get<AppRouter>(),
      getWalletInfoUsecase: di.get<GetWalletInfoUsecase>(),
      observeTripInstantPopup: di.get<ObserveTripInstantPopup>(),
      updateTripInstantStatusUsecase: di.get<UpdateTripStatusUsecase>(),
      skipTripInstantUsecase: di.get<SkipTripInstantUsecase>(),
      getAccountProfileUsecase: di.get<GetAccountProfileUsecase>(),
      getCurrentPositionUsecase: di.get<GetCurrentPositionUsecase>(),
      createChatUsecase: di.get<CreateChatUsecase>(),
      observeNewRoomUsecase: di.get<ObserveNewRoomUsecase>(),
      checkRenewStatusUsecase: di.get<CheckRenewStatusUsecase>(),
      observeTripPopupClosed: di.get<ObserveTripPopupClosed>(),
      setChatRoomIdUsecase: di.get<SetChatRoomIdUsecase>()));

  di.registerFactory(() => CancelTripBloc(router: di.get()));
  di.registerFactory(() => RideConfirmationBloc(router: di.get()));
  di.registerFactory(() => UpcomingRideDetailBloc(di.get(), di.get()));
  di.registerFactory(
      () => RideOnGoingBloc(di.get(), di.get(), di.get(), di.get()));
  di.registerFactory(() => DriverFoundBloc(
        di.get(),
        di.get(),
        di.get(),
        di.get(),
      ));
  di.registerFactory(() => DriverFindingBloc(
      observeNewRoomUsecase: di.get(),
      router: di.get(),
      updateTripInstantStatusUsecase: di.get(),
      observeCurrentTripInstant: di.get(),
      getTripDetailUsecase: di.get()));

  // ========================
  // 6. ACTIVITY & MAP BLOCS
  // ========================
  di.registerFactory(() => MapBloc(
        di.get<FetchGoongAutocompleteUsecase>(),
        di.get<FetchGoongPlaceDetailUsecase>(),
        di.get<FetchGoongReverseGeocodeUsecase>(),
        di.get<AppRouter>(),
        di.get<LocationDs>(),
      ));
  di.registerFactory(() => ActivityHistoryBloc(
      observeCurrentTripInstant: di.get<ObserveCurrentTripInstant>(),
      getScheduleRidesUsecase: di.get<GetScheduleRidesUsecase>(),
      getBookingHistoryUsecase: di.get<GetBookingHistoryUsecase>(),
      getAccountProfileUsecase: di.get<GetAccountProfileUsecase>()));
  di.registerFactory(() => ActivityTripDetailBloc(
      di.get<GetTripDetailUsecase>(),
      di.get<GetAccountProfileUsecase>(),
      di.get(),
      di.get(),
      di.get(),
      di.get(),
      di.get()));
  di.registerFactory(() => RenewDriverActivityBloc(
        renewActivityUsecase: di.get<RenewActivityUsecase>(),
        getWalletInfoUsecase: di.get<GetWalletInfoUsecase>(),
        router: di.get<AppRouter>(),
        getSubscriptionPricesUsecase: di.get<GetSubscriptionPricesUsecase>(),
      ));

  di.registerFactory(() => CarBookingBloc(
        di.get<GetAccountProfileUsecase>(),
        di.get<LocationDs>(),
        di.get<AppRouter>(),
        di.get<FetchGoongReverseGeocodeUsecase>(),
        di.get<CarBookingInstantUsecase>(),
        di.get<CarBookingAirportUsecase>(),
        di.get<CarBookingTourUsecase>(),
        di.get<UpdateUserLocationUsecase>(),
      ));

  // ========================
  // 7. chat
  // ========================
  // chat - Thay đổi từ singleton sang factory để tạo mới sau logout
  di.registerFactory<ChatListBloc>(() => ChatListBloc(
        getListChatRoomsUsecase: di.get<GetListChatRoomsUsecase>(),
        observeMessageComing: di.get<ObserveMessageComing>(),
      ));

  di.registerFactory(() => ChatDetailBloc(
        getWalletInfoUsecase: di.get<GetWalletInfoUsecase>(),
        getListChatUsecase: di.get<GetListChatUsecase>(),
        observeMessageComing: di.get<ObserveMessageComing>(),
        uploadFileUsecase: di.get<UploadFileUsecase>(),
        sendMessageUsecase: di.get<SendMessageUsecase>(),
        sendFileMessageUsecase: di.get<SendFileMessageUsecase>(),
        joinRoomUsecase: di.get<JoinRoomUsecase>(),
        leaveChatRoomUsecase: di.get<LeaveChatRoomUsecase>(),
        observeGetAddressUsecase: di.get<ObserveGetAddressUsecase>(),
      ));

  di.registerFactory(() => AvailableDepositTripBloc(
        di.get(),
        di.get(),
        di.get(),
        di.get(),
        di.get(),
      ));

  di.registerFactory(() => NotificationBloc(di.get(), di.get()));
  di.registerFactory(() => RidePointDetailBloc(di.get(), di.get()));
  di.registerFactory(
      () => RidePointTransferBloc(getUsernameByPhoneUsecase: di.get()));
}
