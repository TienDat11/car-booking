import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/payment-info/payment_info_model.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/domain/repositories/payment_info_repository.dart';
import 'package:dio/dio.dart';

class PaymentInfoRepositoryImpl implements PaymentInfoRepository {
  final ApiClient apiClient;

  PaymentInfoRepositoryImpl({required this.apiClient});

  @override
  Future<List<PaymentInfoEntity>> getPaymentInfo() async {
    try {
      final response = await apiClient.get(ApiEndpoints.paymentInfo);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => (json as List)
            .map((e) => PaymentInfoModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

      final data = apiResponse.data as List<PaymentInfoModel>;

      if (data.isNotEmpty) {
        return data.map((e) => e.toEntity()).toList();
      } else {
        throw AppException(apiResponse.message);
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
