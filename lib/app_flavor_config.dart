// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/services.dart';

class AppFlavorConfig {
  factory AppFlavorConfig() {
    return _instance;
  }

  AppFlavorConfig._internal();

  final channel = const MethodChannel('com.hifive.flavor/app_flavor_config');

  static final AppFlavorConfig _instance = AppFlavorConfig._internal();

  String? _flavor;

  String? get flavor => _flavor;

  Future<void> initialize() async {
    _flavor = await channel.invokeMethod<String>('getCurrentFlavor');
  }
}
