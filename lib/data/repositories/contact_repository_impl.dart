import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/contact/contact_model.dart';
import 'package:carbooking/data/model/subscriptions/package_subscription_model.dart';
import 'package:carbooking/data/model/subscriptions/renew_activity_model.dart';
import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/data/request/update_auto_renewal_body.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';
import 'package:carbooking/domain/entities/contact/contact_entity.dart';
import 'package:carbooking/domain/repositories/contact_zalo_repository.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';
import 'package:dio/dio.dart';

class ContactRepositoryImpl implements ContactZaloRepository {
  final ApiClient apiClient;

  ContactRepositoryImpl({required this.apiClient});

  @override
  Future<ContactEntity> contactZalo() async {
    try {
      final response = await apiClient.get(ApiEndpoints.contactZalo);
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => ContactModel.fromJson(json),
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
}
