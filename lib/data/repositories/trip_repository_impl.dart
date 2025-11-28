import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/booking-acitvity-history/booking_activity_history_model.dart';
import 'package:carbooking/data/model/booking/airport_booking_model.dart';
import 'package:carbooking/data/model/booking/instant_booking_model.dart';
import 'package:carbooking/data/model/booking/tour_booking_model.dart';
import 'package:carbooking/data/model/booking/update_trip_status_model.dart';
import 'package:carbooking/data/model/trip/socket_current_trip_model.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/data/request/booking/booking_airport_body.dart';
import 'package:carbooking/data/request/booking/booking_instant_body.dart';
import 'package:carbooking/data/request/booking/booking_tour_body.dart';
import 'package:carbooking/data/request/update_trip_status_request.dart';
import 'package:carbooking/data/responses/api_list_response.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/booking/airport_booking_entity.dart';
import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/entities/booking/tour_booking_entity.dart';
import 'package:carbooking/domain/entities/geo/address_entity.dart';

import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';
import 'package:carbooking/domain/enums/booking_status.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';
import 'package:carbooking/domain/usecases/trip-deposit/update_trip_status.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class TripRepositoryImpl implements TripRepository {
  final ApiClient apiClient;

  TripRepositoryImpl({required this.apiClient});

  @override
  Future<AirportBookingEntity> bookAirport(BookingAirportBody body) async {
    try {
      final response = await apiClient.post(ApiEndpoints.tripBookAirport,
          data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
          response.data, (json) => AirportBookingModel.fromJson(json));
      if (apiResponse.data != null) {
        return apiResponse.data!.toEntity();
      }
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<TourBookingEntity> bookTour(BookingTourBody body) async {
    try {
      final response =
          await apiClient.post(ApiEndpoints.tripBookTour, data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
          response.data, (json) => TourBookingModel.fromJson(json));
      final tourData = apiResponse.data;
      if (tourData != null) {
        return tourData.toEntity();
      }
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<InstantBookingEntity> bookNow(BookingInstantBody body) async {
    try {
      final response = await apiClient.post(ApiEndpoints.tripBookingNow,
          data: body.toJson());
      final apiResponse = ApiResponse.fromJson(
          response.data, (json) => InstantBookingModel.fromJson(json));
      if (apiResponse.data != null) {
        return apiResponse.data!.toEntity();
      }
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<BookingActivityHistoryEntity> getTripById(String id) async {
    try {
      final url = ApiEndpoints.walletHistoryTripDetail.replaceFirst(':id', id);
      final response = await apiClient.get(url);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => BookingActivityHistoryModel.fromJson(json),
      );

      final data = apiResponse.data;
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
  Future<UpdateTripStatusEntity> updateTripStatus(
      String id, UpdateTripStatusRequest body) async {
    try {
      final response = await apiClient.get('${ApiEndpoints.trip}/$id');
      final apiResponse = ApiResponse.fromJson(
          response.data, (json) => UpdateTripStatusModel.fromJson(json));
      final data = apiResponse.data;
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
  Future<List<BookingActivityHistoryEntity>> getbookingHistory({
    required int limit,
    required int offset,
  }) async {
    try {
      final bookingHistoryResponse = await apiClient.get(
        ApiEndpoints.bookingActivityHistoryUser,
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );

      final historyApi = ApiListResponse.fromJson(
        bookingHistoryResponse.data,
        (json) => BookingActivityHistoryModel.fromJson(json),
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
  Future<List<BookingActivityHistoryEntity>> getScheduleRides({
    required int limit,
    required int offset,
  }) async {
    try {
      final bookingHistoryResponse = await apiClient.get(
        ApiEndpoints.getScheduledRides,
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );

      final scheduleRidesApi = ApiListResponse.fromJson(
        bookingHistoryResponse.data,
        (json) => BookingActivityHistoryModel.fromJson(json),
      );
      final scheduleRidesList = scheduleRidesApi.data;

      if (scheduleRidesList != null) {
        return scheduleRidesList.map((e) => e.toEntity()).toList();
      } else {
        throw AppException(scheduleRidesApi.message);
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<TripDetailEntity?> getTripDetail(String id) async {
    try {
      final res = await apiClient.get(
        '${ApiEndpoints.trip}/$id',
      );

      final result = ApiResponse.fromJson(
        res.data,
        (json) => TripDetailModel.fromJson(json),
      );

      if (result.data != null) {
        return result.data?.toEntity();
      } else {
        throw AppException(result.message);
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<String> setChatRoomId(String tripId, String roomId) async {
    try {
      final url = ApiEndpoints.setChatRoomId.replaceFirst('{id}', tripId);

      final response = await apiClient.patch(
        url,
        data: {
          "chatId": roomId,
        },
      );

      final apiResponse = ApiResponse.fromJson(response.data, (_) => null);

      return apiResponse.message;
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<SocketCurrentTripEntity> getCurrentTrip() async {
    try {
      final res = await apiClient.get(ApiEndpoints.getCurrentTrip);

      final result = ApiResponse.fromJson(
        res.data,
        (json) => SocketCurrentTripModel.fromJson(json),
      );

      if (result.data != null) {
        return result.data!.toEntity();
      } else {
        throw AppException(result.message);
      }
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
