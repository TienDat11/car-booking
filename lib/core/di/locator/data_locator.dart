part of '../di_setup.dart';

Future<void> setupDataLocator() async {
  // Core services
  di.registerLazySingleton<ApiClient>(() => ApiClient());
  di.registerLazySingleton<SocketTokenProvider>(() => StorageTokenProvider());
  di.registerLazySingleton<SocketClient>(
      () => SocketClient(di.get(), di.get(), di.get(), di.get()));
  di.registerLazySingleton<NotificationSocketHandler>(() {
    return NotificationSocketHandler();
  });
  di.registerLazySingleton<TripSocketDs>(() {
    return TripSocketDs();
  });
  di.registerLazySingleton<ChatSocketHandler>(() {
    return ChatSocketHandler();
  });
  di.registerLazySingleton<FirebaseMessaging>(() => FirebaseMessaging.instance);
  di.registerLazySingleton<PermissionManager>(() => PermissionManager());

  // Shared Preferences
  final preferences = await SharedPreferences.getInstance();
  di.registerLazySingleton<SharedPreferences>(() => preferences);

  // Socket manager - đơn giản hóa socket management
  di.registerSingleton<SocketManager>(SocketManager(di.get<SocketClient>()));

  // Repository: Firebase
  di.registerLazySingleton<FirebaseRepository>(
    () => FirebaseRepositoryImpl(firebaseMessaging: di.get()),
  );

  // Repository: Storage (Local)
  di.registerLazySingleton<StorageRepository>(
    () => StorageRepositoryImpl(preferences: di.get()),
  );
  di.registerLazySingleton<TripSocketRepository>(
    () => TripSocketRepositoryImpl(di.get()),
  );

  di.registerLazySingleton<ChatSocketRepository>(
      () => ChatSocketRepositoryImpl(di.get()));

  // Repository: Remote API
  di.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(apiClient: di.get()),
  );
  di.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(apiClient: di.get()),
  );
  di.registerLazySingleton<WalletRepository>(
    () => WalletRepositoryImpl(apiClient: di.get()),
  );
  di.registerLazySingleton<TripRepository>(
    () => TripRepositoryImpl(apiClient: di.get()),
  );
  di.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(apiClient: di.get()),
  );
  di.registerLazySingleton<SubscriptionRepository>(
    () => SubscriptionsRepositoryImpl(apiClient: di.get()),
  );

  //map4d
  di.registerLazySingleton<Map4dPlacesRepository>(
      () => Map4dPlacesRepositoryImpl(di.get()));
  di.registerLazySingleton<Map4dDs>(() => Map4dDs(di.get()));
  di.registerLazySingleton<LocationDs>(() => LocationDs());
  di.registerLazySingleton<LocationRepository>(
      () => LocationRepositoryImpl(di.get()));

  //notifi
  di.registerLazySingleton<NotiSocketRepository>(
      () => NotiSocketRepositoryImpl(di.get()));
  //payment Info
  di.registerLazySingleton<PaymentInfoRepository>(
      () => PaymentInfoRepositoryImpl(apiClient: di.get()));
  //contact Zalo
  di.registerCachedFactory<ContactZaloRepository>(
      () => ContactRepositoryImpl(apiClient: di.get()));
}
