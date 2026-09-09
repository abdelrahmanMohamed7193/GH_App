import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/real_estate/data/models/property_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/models/properties_details_model.dart';

class DetailsSpecsCard extends StatelessWidget {
  final PropertiesDetailsModel property;

  const DetailsSpecsCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: AppColors.softShadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _SpecItem(
              icon: Icons.bed_outlined,
              value: 5,
              label: 'Bed',
              color: const Color(0xFF8C7355),
            ),
            _VerticalDivider(),
            _SpecItem(
              icon: Icons.bathtub_outlined,
              value: 5,
              label: 'Bath',
              color: const Color(0xFF64748B),
            ),
            _VerticalDivider(),
            _SpecItem(
              icon: Icons.square_foot_rounded,
              value: (property.areaInMeters ?? 0).toInt(),
              label: 'Sq.m',
              color: const Color(0xFF5A738E),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecItem extends StatelessWidget {
  final IconData icon;
  final int value;
  final String label;
  final Color color;

  const _SpecItem({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24.sp, color: color),
        SizedBox(height: 6.h),
        Text(
          '$value',
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            color: AppColors.textSecondary,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      width: 1,
      color: AppColors.divider,
    );
  }
}
