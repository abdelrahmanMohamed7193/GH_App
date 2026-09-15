import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/field_visibility.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../data/models/properties_details_model.dart';

class DetailsSpecsCard extends StatelessWidget {
  final PropertiesDetailsModel property;

  const DetailsSpecsCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final specs = <Widget>[];

    final beds = parseCount(property.bedroomsCount);
    if (beds != null) {
      specs.add(
        _SpecItem(
          icon: Icons.bed_outlined,
          value: beds,
          label: context.tr(LangKeys.bed),
          color: const Color(0xFF8C7355),
        ),
      );
    }

    final baths = parseCount(property.bathroomsCount);
    if (baths != null) {
      specs.add(
        _SpecItem(
          icon: Icons.bathtub_outlined,
          value: baths,
          label: context.tr(LangKeys.bath),
          color: const Color(0xFF64748B),
        ),
      );
    }

    final area = parseCount(property.areaInMeters);
    if (area != null) {
      specs.add(
        _SpecItem(
          icon: Icons.square_foot_rounded,
          value: area,
          label: context.tr(LangKeys.sqm),
          color: const Color(0xFF5A738E),
        ),
      );
    }

    if (specs.isEmpty) return const SizedBox.shrink();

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
            for (var i = 0; i < specs.length; i++) ...[
              if (i > 0) _VerticalDivider(),
              specs[i],
            ],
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
