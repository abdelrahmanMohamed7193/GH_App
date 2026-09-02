import 'package:aqarat/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingView extends StatelessWidget {
  const BookingView({super.key});

  final List<Map<String, String>> _bookings = const [
    {
      'title': 'شقة للإيجار - الرياض',
      'location': 'الرياض، حي النرجس',
      'date': '01 سبتمبر 2025',
      'status': 'confirmed',
    },
    {
      'title': 'فيلا للإيجار - جدة',
      'location': 'جدة، حي الشاطئ',
      'date': '15 أغسطس 2025',
      'status': 'pending',
    },
    {
      'title': 'مكتب تجاري - الدمام',
      'location': 'الدمام، وسط المدينة',
      'date': '20 يوليو 2025',
      'status': 'completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'حجوزاتي',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 12.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _bookings.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final b = _bookings[index];
              return _buildBookingItem(
                b['title']!,
                b['location']!,
                b['date']!,
                b['status']!,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBookingItem(
    String title,
    String location,
    String date,
    String status,
  ) {
    final Map<String, dynamic> statusStyle = _getStatusStyle(status);

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.calendar_month_outlined,
              size: 28.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        location,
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
                SizedBox(height: 4.h),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textHint,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: statusStyle['soft'],
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              statusStyle['label'],
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: statusStyle['color'],
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getStatusStyle(String status) {
    switch (status) {
      case 'confirmed':
        return {'label': 'مؤكد', 'color': AppColors.success, 'soft': AppColors.successSoft};
      case 'pending':
        return {'label': 'قيد الانتظار', 'color': AppColors.warning, 'soft': AppColors.warningSoft};
      case 'completed':
        return {'label': 'مكتمل', 'color': AppColors.info, 'soft': AppColors.infoSoft};
      default:
        return {'label': 'ملغي', 'color': AppColors.error, 'soft': AppColors.errorSoft};
    }
  }
}
