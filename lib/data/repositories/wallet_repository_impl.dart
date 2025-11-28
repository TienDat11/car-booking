import 'dart:convert';

import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/wallet/wallet_history_detail_model.dart';
import 'package:carbooking/data/model/wallet/wallet_history_model.dart';
import 'package:carbooking/data/model/wallet/wallet_model.dart';
import 'package:carbooking/data/model/wallet/wallet_transaction_model.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/data/request/wallet-point/with_draw_body.dart';
import 'package:carbooking/data/responses/api_list_response.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/repositories/wallet_repository.dart';
import 'package:dio/dio.dart';

class WalletRepositoryImpl implements WalletRepository {
  final ApiClient apiClient;

  WalletRepositoryImpl({required this.apiClient});

  @override
  Future<WalletEntity> getWalletInfo() async {
    try {
      final response = await apiClient.get(ApiEndpoints.walletUser);
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => WalletModel.fromJson(json),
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
  Future<TransactionEntity> deposit(DepositBody body) async {
    try {
      final response =
          await apiClient.post(ApiEndpoints.walletDeposit, data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => WalletTransactionModel.fromJson(json),
      );
      final data = apiResponse.data?.transactionDetailModel;
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<TransactionEntity> transfer(TransferBody body) async {
    try {
      final response = await apiClient.post(ApiEndpoints.walletTransfer,
          data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => WalletTransactionModel.fromJson(json),
      );
      final data = apiResponse.data?.transactionDetailModel;
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<TransactionEntity> withDraw(WithDrawBody body) async {
    try {
      final response = await apiClient.post(ApiEndpoints.walletWithdraw,
          data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => WalletTransactionModel.fromJson(json),
      );
      final data = apiResponse.data?.transactionDetailModel;
      if (data != null) return data.toEntity();
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<List<WalletHistoryEntity>> getWalletHistory({
    required int limit,
    required int offset,
  }) async {
    try {
      // Step 1: get wallet info
      final walletResponse = await apiClient.get(ApiEndpoints.walletUser);
      final walletApi = ApiResponse.fromJson(
        walletResponse.data,
        (json) => WalletModel.fromJson(json),
      );
      final walletData = walletApi.data;
      if (walletData == null) throw AppException("Wallet info not found.");

      // Step 2: get history by wallet id with limit + offset
      final historyResponse = await apiClient.get(
        '${ApiEndpoints.walletHistoryUser}/${walletData.id}',
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );

      final historyApi = ApiListResponse.fromJson(
        historyResponse.data,
        (json) => WalletHistoryModel.fromJson(json),
      );
      final historyList = historyApi.data;

      if (historyList != null) {
        return historyList.map((e) => e.toEntity()).toList();
      } else {
        throw AppException(historyApi.message);
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<WalletHistoryEntity> getWalletHistoryDetail(String id) async {
  try {
    final response =
        await apiClient.get('${ApiEndpoints.walletHistoryDetail}/$id');

    final apiResponse = ApiResponse.fromJson(
      response.data,
      (json) {
        // nếu json là String thì decode
        if (json is String) {
          final decoded = jsonDecode(json) as Map<String, dynamic>;
          return WalletHistoryModel.fromJson(decoded);
        }
        return WalletHistoryModel.fromJson(json as Map<String, dynamic>);
      },
    );

    final data = apiResponse.data;
    if (data != null) return data.toEntity();

    throw AppException(apiResponse.message);
  } on DioException catch (e) {
    throw e.toAppException();
  } catch (e, st) {
    print('[WalletRepositoryImpl][getWalletHistoryDetail] ❌ $e\n$st');
    throw AppException(e.toString());
  }
}

}
