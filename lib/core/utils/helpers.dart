// import 'package:flutter/material.dart';
//
//
// class Helpers {
//
//
//
//   static String formatDate(DateTime date) {
//     return DateFormat('dd/MM/yyyy', 'ar').format(date);
//   }
//
//   static String formatDateTime(DateTime date) {
//     return DateFormat('dd/MM/yyyy hh:mm a', 'ar').format(date);
//   }
//
//   static String formatTime(DateTime date) {
//     return DateFormat('hh:mm a', 'ar').format(date);
//   }
//
//   static String timeAgo(DateTime date) {
//     final now = DateTime.now();
//     final difference = now.difference(date);
//
//     if (difference.inDays > 365) {
//       return '${(difference.inDays / 365).floor()} سنة';
//     } else if (difference.inDays > 30) {
//       return '${(difference.inDays / 30).floor()} شهر';
//     } else if (difference.inDays > 0) {
//       return '${difference.inDays} يوم';
//     } else if (difference.inHours > 0) {
//       return '${difference.inHours} ساعة';
//     } else if (difference.inMinutes > 0) {
//       return '${difference.inMinutes} دقيقة';
//     } else {
//       return 'الآن';
//     }
//   }
//
//
//
//
//
//   static void showSnackBar(BuildContext context, String message,
//       {bool isError = false}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? AppColors.error : AppColors.success,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       ),
//     );
//   }
//
//
// }
