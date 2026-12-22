import 'package:flutter/material.dart';

/// Hệ thống màu sắc chuẩn của ứng dụng.
abstract final class AppColors {
  // Brand / Primary
  static const Color primary = Color(0xFF6750A4);
  static const Color primaryLight = Color(0xFFEADDFF);
  static const Color primaryDark = Color(0xFF4F378B);

  // Secondary
  static const Color secondary = Color(0xFF625B71);
  static const Color secondaryLight = Color(0xFFE8DEF8);
  static const Color secondaryDark = Color(0xFF4A4458);

  // Neutral / Surface (Light)
  static const Color background = Color(0xFFFDFBFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3EFF7);
  static const Color border = Color(0xFFE0DCE5);
  static const Color divider = Color(0xFFECE8F0);

  // Neutral / Surface (Dark)
  static const Color backgroundDark = Color(0xFF141218);
  static const Color surfaceDark = Color(0xFF1D1B20);
  static const Color surfaceVariantDark = Color(0xFF2B2930);
  static const Color borderDark = Color(0xFF3A3840);

  // Text (Light)
  static const Color textPrimary = Color(0xFF1D1B20);
  static const Color textSecondary = Color(0xFF49454F);
  static const Color textTertiary = Color(0xFF79747E);
  static const Color textDisabled = Color(0xFFACA7B0);

  // Text (Dark)
  static const Color textPrimaryDark = Color(0xFFE6E0E9);
  static const Color textSecondaryDark = Color(0xFFCAC4D0);

  // Semantic / Status
  static const Color success = Color(0xFF2E7D32);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFED6C02);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFB3261E);
  static const Color errorLight = Color(0xFFF9DEDC);
  static const Color info = Color(0xFF0288D1);
  static const Color infoLight = Color(0xFFE1F5FE);

  // Splash
  static const Color splashBg = Color(0xFFFFFDFB);
  static const Color splashAccent = Color(0xFFA8382B);
  static const Color splashSoftPink = Color(0xFFF6E6E4);
  static const Color splashCoral = Color(0xFFD96B43);
  static const Color splashGreen = Color(0xFF2E6F40);
  static const Color splashLine = Color(0xFFEADAD6);
  static const Color splashDotPeach = Color(0xFFF3B7A8);
  static const Color splashDotMint = Color(0xFFA7D7B8);
}
