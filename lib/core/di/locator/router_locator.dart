part of '../di_setup.dart';

void setupRouterLocator() {
  di.registerLazySingleton<AppRouter>(() => AppRouter());
}
