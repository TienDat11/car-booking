import 'dart:io';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapLauncherButton extends StatelessWidget {
  final double destinationLat;
  final double destinationLng;

  const MapLauncherButton({
    super.key,
    required this.destinationLat,
    required this.destinationLng,
  });

  Future<void> _openGoogleMap() async {
    // 1️⃣ URL mở chế độ dẫn đường trong Google Maps app
    final googleMapsAppUrl = Uri.parse(
      'google.navigation:q=$destinationLat,$destinationLng&mode=d',
    );

    // 2️⃣ URL fallback mở Google Maps web
    final googleMapsWebUrl = Uri.parse(
      'https://www.google.com/maps/dir/?api=1'
      '&destination=$destinationLat,$destinationLng'
      '&travelmode=driving',
    );

    // 3️⃣ URL mở cửa hàng ứng dụng nếu chưa cài Google Maps
    final storeUrl = Uri.parse(
      Platform.isAndroid
          ? 'https://play.google.com/store/apps/details?id=com.google.android.apps.maps'
          : 'https://apps.apple.com/app/id585027354', // Google Maps trên App Store
    );

    try {
      // Nếu có Google Maps app → mở trực tiếp
      if (await canLaunchUrl(googleMapsAppUrl)) {
        await launchUrl(googleMapsAppUrl, mode: LaunchMode.externalApplication);
        return;
      }

      // Nếu không → mở web (chế độ xem bản đồ)
      if (await canLaunchUrl(googleMapsWebUrl)) {
        await launchUrl(googleMapsWebUrl, mode: LaunchMode.externalApplication);
        return;
      }

      // Nếu vẫn không mở được → mở Play Store hoặc App Store
      await launchUrl(storeUrl, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Lỗi mở Google Maps: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomOutlinedButton(
      text: 'Mở dẫn đường',
      icon: AppSvgs.mapIcSvg,
      onPressed: _openGoogleMap,
    );
  }
}
