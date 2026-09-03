import 'package:aqarat/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsBottomBar extends StatelessWidget {
  final VoidCallback onCallTap;
  final VoidCallback onChatTap;
  final VoidCallback onBookTap;
  final VoidCallback? onCancelTap;
  final String? status;

  const DetailsBottomBar({
    super.key,
    required this.onCallTap,
    required this.onChatTap,
    required this.onBookTap,
    this.onCancelTap,
    this.status,
  });

  bool get _isBooked {
    final s = status?.toLowerCase() ?? '';
    return s == 'approved' || s == 'pending';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            _CircleIconButton(
              icon: Icons.phone_rounded,
              color: AppColors.success,
              onTap: onCallTap,
            ),
            SizedBox(width: 12.w),
            _CircleIconButton(
              icon: Icons.chat_rounded,
              color: AppColors.info,
              onTap: onChatTap,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: ElevatedButton(
                onPressed: _isBooked ? onCancelTap : onBookTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isBooked ? AppColors.error : AppColors.primary,
                  foregroundColor: AppColors.textWhite,
                  minimumSize: Size(0, 52.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _isBooked ? 'Cancel Booking' : 'Book Now',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 22.sp, color: color),
      ),
    );
  }
}
