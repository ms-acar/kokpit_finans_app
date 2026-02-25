import 'package:flutter/material.dart';

/// Kokpit temalı renk paleti - havacılık göstergeleri esinli.
class AppColors {
  AppColors._();

  // Ana renkler
  static const Color deepNavy = Color(0xFF0D1B2A);
  static const Color navy = Color(0xFF1B263B);
  static const Color slate = Color(0xFF415A77);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF8FAFC);

  // Vurgu: neon yeşil (radar/gösterge) ve turuncu
  static const Color accentGreen = Color(0xFF00E676);
  static const Color accentOrange = Color(0xFFFF6D00);

  // Arka plan ve kart
  static const Color surfaceLight = Color(0xFFF1F5F9);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color textPrimary = Color(0xFF0D1B2A);
  static const Color textSecondary = Color(0xFF64748B);
}
