import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/api_endpoints.dart';
import 'package:carbooking/core/network/api_failure_helper.dart';
import 'package:carbooking/data/model/chat/chat_thread_model.dart';
import 'package:carbooking/data/model/chat/latest_message_model.dart';
import 'package:carbooking/data/model/chat/rooms_chat_history_model.dart';
import 'package:carbooking/data/model/chat/upload_file_model.dart';
import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/data/responses/api_list_response.dart';
import 'package:carbooking/data/responses/api_response.dart';
import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/upload_file_entity.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';
import 'package:dio/dio.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ApiClient apiClient;

  ChatRepositoryImpl({required this.apiClient});

  @override
  Future<ChatThreadEntity> createChatThread(
      CreateChatThreadRequest request) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.chatRoom,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (json) => ChatThreadModel.fromJson(json),
      );

      final threadData = apiResponse.data;
      if (threadData != null) {
        return threadData.toEntity();
      }
      throw AppException(apiResponse.message);
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<List<RoomsChatHistoryEntity>> getListChatRooms({
    required int limit,
    required int offset,
  }) async {
    try {
      final response = await apiClient.get(
        ApiEndpoints.chatRoom,
        queryParameters: {
          'limit': limit,
          'offset': offset,
        },
      );

      final data = response.data['data'] as List<dynamic>?;

      if (data != null && data.isNotEmpty) {
        final result = data
            .map((json) => RoomsChatHistoryModel.fromJson(json).toEntity())
            .toList();

        return result;
      }
      return [];
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<List<LatestMessageEntity>> getListChat({
    required int limit,
    required int offset,
    required String roomId,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  }) async {
    try {
      final response = await apiClient.get(
        ApiEndpoints.chatMessages,
        queryParameters: {
          'limit': limit,
          'offset': offset,
          'roomId': roomId,
          'sortBy': sortBy,
          'sortOrder': sortOrder,
        },
      );

      final data = response.data['data'] as List<dynamic>?;

      if (data != null && data.isNotEmpty) {
        final result = data
            .map((json) => LatestMessageModel.fromJson(json).toEntity())
            .toList();

        return result;
      }
      return [];
    } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<UploadFileEntity> uploadFile({
    required FileMessageRequest body,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(body.file),
      });
      final response = await apiClient.post(
        '${ApiEndpoints.chatFileMessages}/${body.roomId}',
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
        ),
      );
      final data = response.data;
      return UploadFileModel.fromJson(data).toEntity();
      } on DioException catch (e) {
      throw e.toAppException();
    } catch (e) {
      throw AppException(e.toString());
    }
  }
}
