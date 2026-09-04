import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/helpers.dart';
import 'package:aqarat/features/my_bookings/data/models/booking_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback? onTap;

  const BookingCard({
    super.key,
    required this.booking,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusStyle = _getStatusStyle(booking.status ?? '');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: AppColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان (API) مع شارة الحالة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    booking.propertyTitle ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: statusStyle['soft'],
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    statusStyle['label'],
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: statusStyle['color'],
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),

            Divider(height: 20.h, color: AppColors.surfaceVariant),

            // اسم العميل (عنوان مترجم + قيمة API)
            if (booking.customerName != null && booking.customerName!.isNotEmpty) ...[
              _buildInfoRow(
                icon: Icons.person_outline_rounded,
                label: 'customer_name'.tr(),
                value: booking.customerName!,
              ),
              SizedBox(height: 8.h),
            ],

            // تاريخ الوصول
            _buildInfoRow(
              icon: Icons.calendar_month_outlined,
              label: 'check_in'.tr(),
              value: _parseAndFormatDate(booking.checkInDate),
            ),
            SizedBox(height: 8.h),

            // تاريخ المغادرة
            _buildInfoRow(
              icon: Icons.event_available_outlined,
              label: 'check_out'.tr(),
              value: _parseAndFormatDate(booking.checkOutDate),
            ),

            // المبلغ الإجمالي (في حال وجوده)
            if (booking.totalPrice != null) ...[
              SizedBox(height: 8.h),
              _buildInfoRow(
                icon: Icons.payments_outlined,
                label: 'total_price'.tr(),
                value: '${booking.totalPrice}',
                valueColor: AppColors.primary,
                isBold: true,
              ),
            ],

            // الملاحظات (في حال وجودها)
            if (booking.notes != null && booking.notes!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              _buildInfoRow(
                icon: Icons.note_alt_outlined,
                label: 'notes'.tr(),
                value: booking.notes!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
    bool isBold = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16.sp,
          color: AppColors.textSecondary,
        ),
        SizedBox(width: 8.w),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            fontFamily: 'Cairo',
          ),
        ),
        Expanded(
          child: Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: valueColor ?? AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _getStatusStyle(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return {
          'label': 'status_confirmed'.tr(),
          'color': AppColors.success,
          'soft': AppColors.successSoft,
        };
      case 'pending':
        return {
          'label': 'status_pending'.tr(),
          'color': AppColors.warning,
          'soft': AppColors.warningSoft,
        };
      case 'completed':
        return {
          'label': 'status_completed'.tr(),
          'color': AppColors.info,
          'soft': AppColors.infoSoft,
        };
      case 'cancelled':
      case 'canceled':
        return {
          'label': 'status_cancelled'.tr(),
          'color': AppColors.error,
          'soft': AppColors.errorSoft,
        };
      default:
        return {
          'label': status.isNotEmpty ? status : 'status_unknown'.tr(),
          'color': AppColors.textSecondary,
          'soft': AppColors.surfaceVariant,
        };
    }
  }

  String _parseAndFormatDate(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(rawDate);
      return Helpers.formatDate(dateTime);
    } catch (_) {
      return rawDate;
    }
  }
}
