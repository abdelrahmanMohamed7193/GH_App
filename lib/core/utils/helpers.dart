import 'package:aqarat/core/constants/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Helpers {
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy', 'ar').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy hh:mm a', 'ar').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a', 'ar').format(date);
  }

  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} سنة';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} شهر';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} يوم';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ساعة';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} دقيقة';
    } else {
      return 'الآن';
    }
  }

  static void showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  /// فتح رابط الخريطة المباشر (Google Maps Link) أو فتح الإحداثيات إن لم يوجد رابط
  static Future<void> openMapLink({
    String? mapLink,
    double? latitude,
    double? longitude,
  }) async {
    // 1. إذا كان رابط جوجل مابس متوفراً
    if (mapLink != null && mapLink.trim().isNotEmpty) {
      final String trimmed = mapLink.trim();
      final Uri? uri = Uri.tryParse(
        trimmed.startsWith('http') ? trimmed : 'https://$trimmed',
      );
      if (uri != null) {
        try {
          final bool launched = await launchUrl(
            uri,
            mode: LaunchMode.externalNonBrowserApplication,
          );
          if (!launched) {
            await launchUrl(uri, mode: LaunchMode.platformDefault);
          }
          return;
        } catch (e) {
          debugPrint('Error launching map link: $e');
        }
      }
    }

    // 2. إذا لم يتوفر رابط، نستخدم الإحداثيات بدلاً منه
    if (latitude != null && longitude != null) {
      await openMap(latitude, longitude);
    }
  }

  /// فتح إحداثيات الموقع على تطبيق Google Maps الخارجي
  static Future<void> openMap(double? latitude, double? longitude) async {
    if (latitude == null || longitude == null) return;

    // التحقق من صحة الإحداثيات جغرافياً
    if (latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      debugPrint('Invalid coordinates: $latitude, $longitude');
      return;
    }

    final Uri googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );

    try {
      // محاولة فتح الرابط مباشرة بأسلوب externalNonBrowserIntent أو platformDefault
      final bool launched = await launchUrl(
        googleMapsUrl,
        mode: LaunchMode.externalNonBrowserApplication,
      );

      // إذا لم يفتحه كتطبيق خارجي مباشر، يتم فتحه في المتصفح/التطبيق الافتراضي
      if (!launched) {
        await launchUrl(googleMapsUrl, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      debugPrint('Error launching map: $e');
    }
  }
}
