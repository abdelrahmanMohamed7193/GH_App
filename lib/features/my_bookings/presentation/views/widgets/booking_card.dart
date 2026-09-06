import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/helpers.dart';
import 'package:aqarat/features/my_bookings/data/models/booking_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  final String? propertyImageUrl;
  final String? categoryName;
  final VoidCallback? onTap;

  const BookingCard({
    super.key,
    required this.booking,
    this.propertyImageUrl,
    this.categoryName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusStyle = _getStatusStyle(booking.status ?? '');
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.surfaceVariant, width: 1.w),
          boxShadow: AppColors.softShadow,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Property Image Thumbnail with Overlaid Status & Category Badges
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: propertyImageUrl != null && propertyImageUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: propertyImageUrl!,
                                width: 90.w,
                                height: 95.h,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => Container(
                                  width: 90.w,
                                  height: 95.h,
                                  color: AppColors.surfaceVariant,
                                  child: const Center(
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                ),
                                errorWidget: (context, url, error) => _buildPlaceholder(),
                              )
                            : _buildPlaceholder(),
                      ),

                      // Status Badge
                      Positioned(
                        top: 4.h,
                        right: 4.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: statusStyle['soft'],
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            statusStyle['label'],
                            style: TextStyle(
                              fontSize: 9.sp,
                              fontWeight: FontWeight.bold,
                              color: statusStyle['color'],
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 12.w),

                  // 2. Main Content (Category, Title, Customer, Price)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Chip Tag
                        if (categoryName != null && categoryName!.isNotEmpty) ...[
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              categoryName!,
                              style: TextStyle(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                        ],

                        // Property Title
                        Text(
                          booking.propertyTitle ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontFamily: 'Cairo',
                          ),
                        ),

                        // Customer Name Row
                        if (booking.customerName != null && booking.customerName!.isNotEmpty) ...[
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Icon(
                                Icons.person_outline_rounded,
                                size: 14.sp,
                                color: AppColors.textSecondary,
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  booking.customerName!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.textSecondary,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],

                        SizedBox(height: 6.h),

                        // Total Price Tag
                        if (booking.totalPrice != null)
                          Row(
                            children: [
                              Text(
                                '${booking.totalPrice}',
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'EGP',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 3. Bottom Dates Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant.withOpacity(0.4),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDateItem(
                    label: 'check_in'.tr(),
                    date: _parseAndFormatDate(booking.checkInDate),
                    icon: Icons.login_rounded,
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 14.sp,
                    color: AppColors.textSecondary,
                  ),
                  _buildDateItem(
                    label: 'check_out'.tr(),
                    date: _parseAndFormatDate(booking.checkOutDate),
                    icon: Icons.logout_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 90.w,
      height: 95.h,
      color: AppColors.primary.withOpacity(0.08),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home_work_outlined, size: 28.sp, color: AppColors.primary),
          SizedBox(height: 2.h),
          Text(
            'ID: #${booking.propertyId ?? ''}',
            style: TextStyle(
              fontSize: 9.sp,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateItem({
    required String label,
    required String date,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, size: 14.sp, color: AppColors.primary),
        SizedBox(width: 6.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
            ),
            Text(
              date,
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontFamily: 'Cairo',
              ),
            ),
          ],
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
    if (rawDate == null || rawDate.isEmpty) return '-';
    try {
      final dateTime = DateTime.parse(rawDate);
      return Helpers.formatDate(dateTime);
    } catch (_) {
      return rawDate;
    }
  }
}
