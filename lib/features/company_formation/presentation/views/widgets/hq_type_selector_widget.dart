import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HqTypeSelectorWidget extends StatelessWidget {
  final String? selectedValue;
  final ValueChanged<String?> onChanged;

  const HqTypeSelectorWidget({
    super.key,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(LangKeys.hqStatus),
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 8.h),
        _buildRadioTile(
          value: 'hasHQ',
          title: context.tr(LangKeys.hasHQ),
          groupValue: selectedValue,
          onChanged: onChanged,
        ),
        _buildRadioTile(
          value: 'needsVirtualOffice',
          title: context.tr(LangKeys.needsVirtualOffice),
          groupValue: selectedValue,
          onChanged: onChanged,
        ),
        _buildRadioTile(
          value: 'needsWorkspace',
          title: context.tr(LangKeys.needsWorkspace),
          groupValue: selectedValue,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildRadioTile({
    required String value,
    required String title,
    required String? groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    final isSelected = value == groupValue;
    // Material (not Container/DecoratedBox) paints the background so the
    // inner RadioListTile's ink splash has a Material ancestor to paint on.
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: isSelected ? AppColors.primarySoft : AppColors.grey50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: BorderSide(
            color: isSelected ? AppColors.primary : AppColors.grey200,
            width: 1.2,
          ),
        ),
        child: RadioListTile<String>(
          value: value,
          groupValue: groupValue,
          onChanged: onChanged,
          activeColor: AppColors.primary,
          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          dense: true,
        ),
      ),
    );
  }
}
