import 'package:aqarat/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAvatar extends StatelessWidget {
  final double size;
  final double borderWidth;

  const ProfileAvatar({
    super.key,
    this.size = 84,
    this.borderWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 12.r,
            offset: Offset(0, 6.h),
          ),
        ],
        border: Border.all(
          color: AppColors.surface,
          width: borderWidth.w,
        ),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/user1.png',
          width: size.w,
          height: size.w,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
