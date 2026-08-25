import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../../../../core/constants/app_colors.dart';

class VerifyEmailForm extends StatelessWidget {
  const VerifyEmailForm({super.key, required this.onCompleted});

  final void Function(String) onCompleted;

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: 6,
      animationType: AnimationType.fade,
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(12.r),
        fieldHeight: 50.h,
        fieldWidth: 48.w,
        activeFillColor: AppColors.surface,
        inactiveFillColor: AppColors.surfaceVariant,
        selectedFillColor: AppColors.primarySoft,
        activeColor: AppColors.primary,
        inactiveColor: AppColors.grey300,
        selectedColor: AppColors.primary,
        borderWidth: 1.5,
      ),
      enableActiveFill: true,
      keyboardType: TextInputType.number,
      textStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        fontFamily: 'Cairo',
      ),
      onChanged: (value) {},
      onCompleted: onCompleted,
    );
  }
}
