import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:carbooking/domain/repositories/firebase_repository.dart';

class FirebaseRepositoryImpl implements FirebaseRepository {
  final FirebaseMessaging _firebaseMessaging;

  FirebaseRepositoryImpl({FirebaseMessaging? firebaseMessaging})
      : _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance;

  @override
  Future<String?> getDeviceToken() async {
    String? diviceToken = 'String';
    if (Platform.isAndroid) {
      diviceToken = await _firebaseMessaging.getToken();
    }
    return diviceToken;
  }
}
