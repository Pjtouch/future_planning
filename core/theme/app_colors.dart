import 'package:flutter/material.dart';

abstract final class AppColors {
  static const royalBlue = Color(0xFF1E3A8A);
  static const royalBlueLight = Color(0xFF3B82F6);
  static const royalBlueSoft = Color(0xFFDBEAFE);

  static const wineRed = Color(0xFF722F37);
  static const wineRedLight = Color(0xFF9B2335);
  static const wineRedSoft = Color(0xFFFCE7F3);

  static const checkGreen = Color(0xFF25D366);
  static const checkGreenDark = Color(0xFF1DA851);

  static const surface = Color(0xFFF8FAFC);
  static const card = Colors.white;
  static const textPrimary = Color(0xFF0F172A);
  static const textSecondary = Color(0xFF64748B);

  static const gradientAuth = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEFF6FF), Color(0xFFFDF2F8), Color(0xFFEFF6FF)],
  );

  static const gradientTaskList = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFDBEAFE), Color(0xFFF8FAFC)],
  );
}
