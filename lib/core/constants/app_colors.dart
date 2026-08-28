import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF1A3A5C);
  static const Color primaryLight = Color(0xFF2E5A8A);
  static const Color primaryDark = Color(0xFF0F2640);

  static const Color secondary = Color(0xFFC8A951);
  static const Color secondaryLight = Color(0xFFE0C878);
  static const Color secondaryDark = Color(0xFFA8842F);

  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F4F8);
  static const Color cardColor = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color onPrimary = Color(0xFFEAF1F8);

  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color accentRed = Color(0xFFE53935);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  static const Color successSoft = Color(0xFFE7F7F1);
  static const Color errorSoft = Color(0xFFFDECEC);
  static const Color warningSoft = Color(0xFFFEF3E2);
  static const Color infoSoft = Color(0xFFE8F1FE);
  static const Color primarySoft = Color(0xFFEAF1F8);

  static const Color divider = Color(0xFFE5E7EB);
  static const Color scaffoldBackground = Color(0xFFF5F7FA);
  static const Color shadow = Color(0x140F2640);

  static const Color specBed = Color(0xFF8C7355);
  static const Color specBath = Color(0xFF64748B);
  static const Color specArea = Color(0xFF5A738E);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryLight],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [primaryDark, primary, primaryLight],
  );

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: shadow,
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];
}
