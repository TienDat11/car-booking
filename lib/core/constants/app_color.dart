import 'package:flutter/material.dart';

class AppColor {
  // Ride now color
  static const Color primary = Color(0xFF2C91DC);
  static const Color primaryLight = Color(0xFFE0F7FF);
  static const Color surfaceWhite = Color(0xFFFBFCFF);
  static const Color surfaceGrey = Color(0xFFF5F7FA);
  static const Color textPrimary = Color(0xFF141414);
  static const Color textPrimaryPhone = Color(0xFF141414);
  static const Color textSecondary = Color(0xFF636366);
  static const Color textPrimary2 = Color(0xFF3A3A3C);
  static const Color textBlack = Color(0xFF28282A);

  // Neutral
  static const Color neutral100 = Color(0xFFF0F0F0);
  static const Color neutral200 = Color(0xFFDDDDE5);
  static const Color neutral400 = Color(0xFF949499);
  static const Color neutral900 = Color(0xFF141414);

  // Orange
  static const Color orange100 = Color(0xFFFFEDD5);
  static const Color orange500 = Color(0xFFF97316);

  // Green
  static const Color green50 = Color(0xFFF0FDF4);
  static const Color green600 = Color(0xFF16A34A);

  // Red
  static const Color red100 = Color(0xFFFEE2E2);
  static const Color red500 = Color(0xFFEF4444);

  // Blue
  static const Color blue100 = Color(0xFFD0F0FD); // thêm nếu cần
  static const Color blue500 = Color(0xFF0284C7);
  static const Color k0284C7 = Color(0xFF0284C7); // giữ nguyên theo key cũ

  // Accent
  static const Color accentAlert = Color(0xFFFF1818);
  static const Color accentSuccess = Color(0xFF22C55E);

  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);

  // Gradient (không thể là const vì List const Color chưa được Flutter hỗ trợ trực tiếp)
  static const List<Color> primaryGradient = [
    Color(0xFF7ECEE9),
    primary,
  ];
}
