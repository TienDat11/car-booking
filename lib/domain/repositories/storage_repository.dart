// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/domain/enums/enum.dart';

abstract class StorageRepository {
  String? getAccessToken();
  String? getRefreshToken();
  String? getProfileId();
  void setProfileId(String profileId);
  void setAccessToken(String accessToken);
  void setRefreshToken(String refreshToken);
  void clearProfileId();
  void clearAccessToken();
  void clearRefreshToken();
  UserType getProfileRole();
  void setProfileRole(UserType type);
  void clearProfileRole();
  Future<void> clear();
  void setLocale(String locale);
  Locale getLocale();
}
