import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/data/request/auth/change_password_body.dart';
import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';

abstract class UserRepository {
  Future<ApiResponse> changePassword(ChangePasswordBody body);
  Future<UserEntity> getAccountProfile();
  Future<ApiResponse> deleteAccount();
  Future<bool> patchAccountProfile(UpdateAccountProfileBody body);
  Future<bool> updateUserOnline(bool isOnline, String userId);
  Future<String> getUsernameByPhone(String phone);
}
