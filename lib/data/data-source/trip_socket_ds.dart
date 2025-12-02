import 'dart:async';
import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/socket/socket_event.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/data/model/trip/socket_current_trip_model.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/data/model/trip/socket_trip_instant_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_popup_closed_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:flutter/foundation.dart';

class TripSocketDs {
  final _depositCtrl =
      StreamController<List<SocketDepositTripModel>>.broadcast();
  final _reminderCtrl = StreamController<SocketDepositTripModel>.broadcast();
  final _depositPopupCtrl =
      StreamController<List<Map<String, dynamic>>>.broadcast();
  final _currentTripCtrl =
      StreamController<SocketCurrentTripEntity?>.broadcast();
  final _instantPopupCtrl =
      StreamController<SocketTripInstantEntity?>.broadcast();
  final _userLocationCtrl = StreamController<Map<String, dynamic>>.broadcast();
  final _tripPopupClosedCtrl =
      StreamController<TripPopupClosedEntity>.broadcast();

  Stream<List<SocketDepositTripModel>> get tripDeposit$ => _depositCtrl.stream;
  Stream<SocketDepositTripModel> get tripDepositReminderPopup$ =>
      _reminderCtrl.stream;
  Stream<List<Map<String, dynamic>>> get tripDepositPopup$ =>
      _depositPopupCtrl.stream;
  Stream<SocketCurrentTripEntity?> get currentTrip$ => _currentTripCtrl.stream;
  Stream<SocketTripInstantEntity?> get tripInstantPopup$ =>
      _instantPopupCtrl.stream;
  Stream<Map<String, dynamic>> get userLocation$ => _userLocationCtrl.stream;
  Stream<TripPopupClosedEntity> get tripPopupClosed$ => _tripPopupClosedCtrl.stream;

  /// Đăng ký sự kiện từ SocketClient
  void registerEvents(SocketClient socketClient) {
    LogUtils.printLongDebug('[SOCKET] Registering trip events');
    // popup cuốc đặt trước
    socketClient.on(TripEvents.tripDepositNotification, (data) {
      LogUtils.printLongDebug('[SOCKET] tripDepositNotification: $data');
      ToastUtils.showAvailableTripsDialog(tripCount: data);
    });
    // Gửi danh sách cuốc đặt trước đến tài xế đủ điều kiện
    socketClient.on(TripEvents.tripDeposit, (data) {
      LogUtils.printLongDebug('[SOCKET] Received trip deposit data: $data');
      // Kiểm tra xem data['data'] có phải là List không
      if (data['data'] is List) {
        final trips = (data['data'] as List)
            .map((e) => SocketDepositTripModel.fromJson(e))
            .toList();
        // Đưa dữ liệu vào stream
        _depositCtrl.add(trips);
      } else {
        LogUtils.printLongDebug('[SOCKET] Error: data["data"] is not a List');
      }
    });

    // Gửi nhắc popup đến tài xế
    socketClient.on(TripEvents.tripDepositReminderPopup, (data) {
      LogUtils.printLongDebug(
          '[SOCKET] Received trip deposit reminder popup: $data');
      final datas =
          SocketDepositTripModel.fromJson(data as Map<String, dynamic>);
      _reminderCtrl.add(datas);
    });

    socketClient.on(TripEvents.tripDepositPopup, (data) {
      LogUtils.printLongDebug('[SOCKET] Received trip deposit popup: $data');
      // _depositPopupCtrl.add(List<Map<String, dynamic>>.from(data));
    });
    // Gửi cuốc hiện tại
    socketClient.on(TripEvents.currentTrip, (data) {
      LogUtils.printLongDebug('[SOCKET] Received current trip: $data');
      _currentTripCtrl.add(data == null
          ? null
          : SocketCurrentTripModel.fromJson(data).toEntity());
      LogUtils.printLongDebug('[SOCKET] Processed current trip');
    });
    //Gửi popup cuốc instant đến tài xế hoặc admin
    socketClient.on(TripEvents.tripInstantPopup, (data) {
      LogUtils.printLongDebug('[SOCKET] Received trip instant popup: $data');
      _instantPopupCtrl.add(SocketTripInstantModel.fromJson(data).toEntity());
      LogUtils.printLongDebug('[SOCKET] Processed trip instant popup');
    });
    //  Xem vị trí cuốc xe hiện tại
    socketClient.on(TripEvents.userLocation, (data) {
      LogUtils.printLongDebug('[SOCKET] Received user location: $data');
      _userLocationCtrl.add(Map<String, dynamic>.from(data));
    });
    // Popup closed event - kill switch for other drivers
    socketClient.on('trip_popup_closed', (data) {
      LogUtils.printLongDebug('[SOCKET] Received trip popup closed: $data');
      try {
        final popupClosed = TripPopupClosedEntity.fromJson(data as Map<String, dynamic>);
        if (popupClosed.isValid) {
          _tripPopupClosedCtrl.add(popupClosed);
          LogUtils.printLongDebug('[SOCKET] Processed trip popup closed: tripId=${popupClosed.tripId}, status=${popupClosed.popupStatus}');
        } else {
          LogUtils.printLongDebug('[SOCKET] Invalid trip popup closed data: $data');
        }
      } catch (e, stackTrace) {
        LogUtils.printLongDebug('[SOCKET] Error parsing trip popup closed: $e\n$stackTrace');
      }
    });
  }

  void updateTripStatus(
      SocketClient socketClient, String tripId, String status) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting updateTripStatus for tripId: $tripId, status: $status');
    socketClient.emit(TripEvents.updateTripStatus, {
      'id': tripId,
      'updateStatusTripDto': {'status': status}
    });
  }

  void cancelTripDeposit(SocketClient socketClient, String tripId) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting cancelTripDeposit for tripId: $tripId');
    socketClient.emit(TripEvents.cancelTripDeposit, tripId);
  }

  void showTripDeposit(SocketClient socketClient, int limit, int offset) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting showTripDeposit with limit: $limit, offset: $offset');
    socketClient
        .emit(TripEvents.showTripDeposit, {'limit': limit, 'offset': offset});
  }

  void skipTripDeposit(SocketClient socketClient, String tripId) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting skipTripDeposit for tripId: $tripId');
    socketClient.emit(TripEvents.skipTripDeposit, tripId);
  }

  void getCurrentTrip(SocketClient socketClient) {
    LogUtils.printLongDebug('[SOCKET] Emitting getCurrentTrip');
    socketClient.emit(TripEvents.getCurrentTrip, {});
  }

  void updateTripInstantStatus(SocketClient socketClient, String tripId,
      TripStatus status, CancelReasonType? reason) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting updateTripInstantStatus for tripId: $tripId, status: ${status.value}, reason: ${reason?.value}');
    socketClient.emit(TripEvents.updateTripStatus, {
      'id': tripId,
      'updateStatusTripDto': {
        'status': status.value,
        if (reason != null) 'reason': reason.value,
      },
    });
  }

  void updateUserLocation(
      SocketClient socketClient, double lat, double lng, String province) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting updateUserLocation with lat: $lat, lng: $lng, province: $province');
    socketClient.emit(TripEvents.updateUserLocation, {
      'coordinates': {'lat': lat, 'lon': lng},
      'province': province
    });
  }

  void skipTripInstant(SocketClient socketClient, String tripId) {
    LogUtils.printLongDebug(
        '[SOCKET] Emitting skipTripInstant for tripId: $tripId');
    socketClient.emit(TripEvents.skipTripInstant, tripId);
  }

  void dispose() {
    LogUtils.printLongDebug('[SOCKET] Disposing TripSocketHandler');
    _depositCtrl.close();
    _reminderCtrl.close();
    _depositPopupCtrl.close();
    _currentTripCtrl.close();
    _instantPopupCtrl.close();
    _userLocationCtrl.close();
    _tripPopupClosedCtrl.close();
  }
}
