// Dart imports:
import 'dart:ui';

// Package imports:
import 'package:shared_preferences/shared_preferences.dart';

// Project imports:
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/core/constants/constants.dart';

class StorageRepositoryImpl extends StorageRepository {
  final SharedPreferences preferences;

  StorageRepositoryImpl({
    required this.preferences,
  });

  // access_token
  final String kAccessTokenKey = 'ACCESS_TOKEN_KEY';
  // refresh_token
  final String kRefreshTokenKey = 'REFRESH_TOKEN_KEY';
  // profile_id
  final String kProfileIdKey = 'PROFILE_ID_KEY';

  final String kLocaleKey = 'LOCALE_KEY';

  // kProfileRole
  final String kProfileRoleKey = 'PROFILE_ROLE_KEY';

  @override
  String? getAccessToken() {
    return preferences.getString(kAccessTokenKey);
  }

  @override
  void setAccessToken(String accessToken) {
    preferences.setString(kAccessTokenKey, accessToken);
  }

  @override
  String? getRefreshToken() {
    return preferences.getString(kRefreshTokenKey);
  }

  @override
  void setRefreshToken(String refreshToken) {
    preferences.setString(kRefreshTokenKey, refreshToken);
  }

  @override
  Future<void> clear() async {
    await preferences.remove(kAccessTokenKey);
    await preferences.remove(kProfileIdKey);
    await preferences.remove(kRefreshTokenKey);
    await preferences.remove(kProfileRoleKey);
  }

  @override
  String? getProfileId() {
    return preferences.getString(kProfileIdKey);
  }

  @override
  void setProfileId(String profileId) {
    preferences.setString(kProfileIdKey, profileId);
  }

  @override
  void clearAccessToken() {
    preferences.remove(kAccessTokenKey);
  }

  @override
  void clearProfileId() {
    preferences.remove(kProfileIdKey);
  }

  @override
  void clearRefreshToken() {
    preferences.remove(kRefreshTokenKey);
  }

  @override
  void clearProfileRole() {
    preferences.remove(kProfileRoleKey);
  }

  @override
  UserType getProfileRole() {
    final String? userType = preferences.getString(kProfileRoleKey);
    if (userType == null || userType.isEmpty) {
      return UserType.DRIVER;
    }
    return UserType.fromValue(userType);
  }

  @override
  void setProfileRole(UserType type) {
    preferences.setString(kProfileRoleKey, type.value);
  }

  @override
  Locale getLocale() {
    final String? savedLocale = preferences.getString(kLocaleKey);
    if (savedLocale == null || savedLocale.isEmpty) {
      return const Locale('vi');
    }
    return Locale(savedLocale);
  }

  @override
  void setLocale(String locale) {
    preferences.setString(kLocaleKey, locale);
  }
}
