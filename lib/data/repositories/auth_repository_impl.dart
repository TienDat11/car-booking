import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/features/auth/data/model/response/auth_tokens_model.dart';
import 'package:carbooking/data/request/auth/forgot_password_request_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_reset_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_verify_body.dart';
import 'package:carbooking/data/request/auth/login_body.dart';
import 'package:carbooking/data/request/auth/register_body.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/auth/auth_tokens_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/repositories/auth_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient apiClient;

  AuthRepositoryImpl({required this.apiClient});

  @override
  Future<AuthTokensEntity> register(RegisterBody request) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.register,
        data: request.toJson(),
      );
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => AuthTokensModel.fromJson(json),
      );
      final data = apiResponse.data;
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<AuthTokensEntity> login(LoginBody request, UserType userType) async {
    try {
      String url = switch (userType) {
        UserType.DRIVER => ApiEndpoints.driverLogin,
        UserType.PARTNER => ApiEndpoints.partnerLogin,
        _ => throw AppException('Unsupported user type'),
      };
      final response = await apiClient.post(url, data: request.toJson());
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => AuthTokensModel.fromJson(json),
      );
      final data = apiResponse.data;
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<void> forgotPasswordRequest(ForgotPasswordRequestBody request) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.forgotPasswordRequest,
        data: request.toJson(),
      );
      ApiResponse.fromJson(response.data, (_) => null);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<String> forgotPasswordVerify(ForgotPasswordVerifyBody request) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.forgotPasswordVerify,
        data: request.toJson(),
      );
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => json['phone']?.toString() ?? '',
      );
      return apiResponse.data.toString();
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<void> forgotPasswordReset(ForgotPasswordResetBody request) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.forgotPasswordReset,
        data: request.toJson(),
      );
      ApiResponse.fromJson(response.data, (_) => null);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
Future<void> logout() async {
  try {
    final response = await apiClient.post(ApiEndpoints.logout);

    final apiResponse = ApiResponse.fromJson(response.data, (_) => null);
    debugPrint('Logout message: ${apiResponse.message}');
    
  } on DioException catch (e) {
    throw e.toAppException();
  } catch (e) {
    throw AppException(e.toString());
  }
}

}
