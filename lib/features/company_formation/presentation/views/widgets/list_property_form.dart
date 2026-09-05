import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ListPropertyForm extends StatelessWidget {
  const ListPropertyForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(LangKeys.listProperty),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 12.h),
        CustomTextField(
          labelText: context.tr(LangKeys.realEstate),
          hintText: 'Example: Modern Villa',
          prefixIcon: Icons.title_outlined,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(LangKeys.nameRequired);
            }
            return null;
          },
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          labelText: context.tr(LangKeys.phone),
          hintText: context.tr(LangKeys.phoneHint),
          prefixIcon: Icons.phone_outlined,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: CustomTextField(
                labelText: context.tr(LangKeys.bed),
                hintText: '3',
                prefixIcon: Icons.bed_outlined,
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: CustomTextField(
                labelText: context.tr(LangKeys.bath),
                hintText: '2',
                prefixIcon: Icons.bathtub_outlined,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          labelText: context.tr(LangKeys.additionalNotes),
          hintText: context.tr(LangKeys.additionalNotes),
          prefixIcon: Icons.note_alt_outlined,
          maxLines: 3,
        ),
      ],
    );
  }
}
