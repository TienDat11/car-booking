import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/subscriptions/package_subscription_model.dart';
import 'package:carbooking/data/model/subscriptions/renew_activity_model.dart';
import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/data/request/update_auto_renewal_body.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';
import 'package:dio/dio.dart';

class SubscriptionsRepositoryImpl implements SubscriptionRepository {
  final ApiClient apiClient;

  SubscriptionsRepositoryImpl({required this.apiClient});

  @override
  Future<RenewActivityEntity> renew(RenewActivityBody body) async {
    try {
      final response =
          await apiClient.post(ApiEndpoints.renewAccount, data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => RenewActivityModel.fromJson(json),
      );
      final data = apiResponse.data;
      print(data);
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<PackageSubscriptionEntity> getPackagePrice() async {
    try {
      final response = await apiClient.get(ApiEndpoints.getSubscriptionsPrices);
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => PackageSubscriptionModel.fromJson(json),
      );
      final data = apiResponse.data;
      print(data);
      if (data != null) {
        return data.toEntity();
      }
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<String> autoRenewal(String userId, UpdateAutoRenewalBody body) async {
    try {
      final url =
          ApiEndpoints.updateAutoRenewal.replaceFirst('{userId}', userId);

      final response = await apiClient.patch(
        url,
        data: body.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => null,
      );

      if (apiResponse.message.isNotEmpty) {
        return apiResponse.message;
      }

      throw AppException('Không có thông báo phản hồi từ server');
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<CheckRenewStatusEntity> checkRenew() async {
    try {
      final response = await apiClient.get(ApiEndpoints.checkRenewStatus);

      // Lấy giá trị enabled từ response
      final enabled = response.data['data']?['enabled'] ?? false;

      return CheckRenewStatusEntity(enabled: enabled);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
