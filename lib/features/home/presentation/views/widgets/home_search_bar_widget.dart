import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSearchBarWidget extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onFilterTap;
  final bool readOnly;
  final String? hintText;

  const HomeSearchBarWidget({
    super.key,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onFilterTap,
    this.readOnly = false,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Search Input Field
        Expanded(
          child: Container(
            height: 52.h,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 14.w),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.grey200,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: AppColors.grey400,
                  size: 22.sp,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: TextField(
                    controller: controller,
                    readOnly: readOnly,
                    onTap: onTap,
                    onChanged: onChanged,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                    decoration: InputDecoration(
                      hintText: hintText ?? context.tr(LangKeys.searchYourPlace),
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textHint,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),

        // Filter Action Button
        // Material(
        //   color: Colors.transparent,
        //   child: InkWell(
        //     onTap: onFilterTap ?? () {},
        //     borderRadius: BorderRadius.circular(16.r),
        //     child: Container(
        //       width: 52.w,
        //       height: 52.h,
        //       decoration: BoxDecoration(
        //         color: const Color(0xFF223344),
        //         borderRadius: BorderRadius.circular(16.r),
        //         boxShadow: [
        //           BoxShadow(
        //             color: const Color(0xFF223344).withValues(alpha: 0.25),
        //             blurRadius: 8,
        //             offset: const Offset(0, 4),
        //           ),
        //         ],
        //       ),
        //       child: Center(
        //         child: Icon(
        //           Icons.tune_rounded,
        //           color: Colors.white,
        //           size: 22.sp,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
