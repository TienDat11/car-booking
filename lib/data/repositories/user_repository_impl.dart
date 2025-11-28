import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/auth/user_model.dart';
import 'package:carbooking/data/request/auth/change_password_body.dart';
import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';
import 'package:dio/dio.dart';

class UserRepositoryImpl implements UserRepository {
  final ApiClient apiClient;

  UserRepositoryImpl({required this.apiClient});

  @override
  Future<ApiResponse> changePassword(ChangePasswordBody body) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.changePassword,
        data: body.toJson(),
      );
      return ApiResponse.fromJson(response.data, (_) => null);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<UserEntity> getAccountProfile() async {
    try {
      final response = await apiClient.get(ApiEndpoints.getMe);
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => UserModel.fromJson(json),
      );

      final data = apiResponse.data;
      if (data != null) {
        return data.toEntity();
      } else {
        throw AppException("No user data found.");
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<ApiResponse> deleteAccount() async {
    try {
      final response = await apiClient.delete(ApiEndpoints.deleteAccount);
      return ApiResponse.fromJson(response.data, (_) => null);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<bool> patchAccountProfile(UpdateAccountProfileBody body) async {
    try {
      await apiClient.patch(
        ApiEndpoints.updateAccount,
        data: body.toJson(),
      );
      return true;
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<bool> updateUserOnline(bool isOnline, String userId) async {
    try {
      await apiClient.put(
        '${ApiEndpoints.isUserOnline}/$userId/online-status',
        data: {'isOnline': isOnline},
      );
      return true;
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<String> getUsernameByPhone(String phone) async {
    try {
      final body = {'phone': phone}; // 👈 m quên định nghĩa body
      final response = await apiClient.post(
        ApiEndpoints.getUsernameByPhone,
        data: body,
      );

      // 👇 parse JSON để lấy tên người dùng
      final data = response.data['data'];
      if (data == null || data['fullName'] == null) {
        throw AppException('Không tìm thấy tên người dùng');
      }

      return data['fullName'] as String;
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
