import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ==================== BRAND COLORS ====================
  // Primary (Forest Green Palette - من الصورة الأولى والتحليل)
  static const Color primary = Color(0xFF113E2B); // الأخضر الملكي الرئيسي
  static const Color primaryLight = Color(
    0xFF1F5C42,
  ); // درجة أخف للـ Gradient والأزرار الثانوية
  static const Color primaryDark = Color(
    0xFF09281B,
  ); // درجة أغمق للـ Dark Mode والـ Shadows

  // Secondary (Gold Palette - من الصورة والباليت الذهبية)
  static const Color secondary = Color(0xFFCBB079); // الذهبي الرئيسي
  static const Color secondaryLight = Color(
    0xFFDFC99A,
  ); // درجة فاتحة للـ Soft Effects
  static const Color secondaryDark = Color(
    0xFFA58A52,
  ); // درجة أغمق للـ Borders والرموز

  // Accent & Cream Highlights (درجة البيج العاجي من الباليت)
  static const Color accentBeige = Color(0xFFEADEC9);

  // ==================== SURFACES & BACKGROUNDS ====================
  static const Color background = Color(
    0xFFF9F9F8,
  ); // خلفية التطبيق النظيفة Off-White
  static const Color scaffoldBackground = Color(
    0xFFF5F6F5,
  ); // خلفية الـ Scaffolds
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(
    0xFFEFF1EE,
  ); // خلفية الكروت والـ Inputs الفاتحة
  static const Color cardColor = Color(0xFFFFFFFF);

  // ==================== TYPOGRAPHY & TEXT ====================
  static const Color textPrimary = Color(
    0xFF2D3134,
  ); // الرمادي الفحمي الداكن بدلاً من الأسود الصريح (مريح للعين)
  static const Color textSecondary = Color(0xFF656A6E);
  static const Color textHint = Color(0xFF9EA3A7);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color onPrimary = Color(0xFFF0F5F2);

  // ==================== NEUTRALS / GREYS ====================
  static const Color grey50 = Color(0xFFF9FAFA);
  static const Color grey100 = Color(0xFFF2F4F3);
  static const Color grey200 = Color(0xFFE4E7E5);
  static const Color grey300 = Color(0xFFD1D5D3);
  static const Color grey400 = Color(0xFF9EA3A7);
  static const Color grey500 = Color(0xFF656A6E);
  static const Color grey600 = Color(0xFF4A4E51);
  static const Color grey700 = Color(0xFF333739);
  static const Color grey800 = Color(0xFF212426);
  static const Color grey900 = Color(
    0xFF070707,
  ); // الأسود العميق جداً من الصورة

  // ==================== STATE & FEEDBACK ====================
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color accentRed = Color(0xFFE53935);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  static const Color successSoft = Color(0xFFE7F7F1);
  static const Color errorSoft = Color(0xFFFDECEC);
  static const Color warningSoft = Color(0xFFFEF3E2);
  static const Color infoSoft = Color(0xFFE8F1FE);
  static const Color primarySoft = Color(
    0xFFE8F2ED,
  ); // خلفية ناعمة هادئة مستوحات من الأخضر الجديد

  // ==================== DIVIDERS & SHADOWS ====================
  static const Color divider = Color(0xFF070707);
  static const Color shadow = Color(
    0x1409281B,
  ); // الظل أخذ لمحة بسيطة جداً من درجة الأخضر الداكن ليناسب الهوية

  // ==================== PROPERTY SPECS ====================
  static const Color specBed = Color(0xFF1F5C42); // تم توحيدها مع الذهبي
  static const Color specBath = Color(
    0xFF1F5C42,
  ); // تم توحيدها مع الرمادي الفحمي
  static const Color specArea = Color(0xFF1F5C42); // درجة من الأخضر

  // ==================== GRADIENTS ====================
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
    BoxShadow(color: shadow, blurRadius: 16, offset: const Offset(0, 6)),
  ];
}
