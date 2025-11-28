import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

final player = AudioPlayer();

Future<void> playNotificationSound() async {
  try {
    await player.stop();
    await player.play(AssetSource('sounds/notification.mp3'));
  } catch (e) {
    debugPrint("⚠️ Lỗi phát âm thanh: $e");
  }
}