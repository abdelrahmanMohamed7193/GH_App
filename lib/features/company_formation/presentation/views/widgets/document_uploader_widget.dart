import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DocumentUploaderWidget extends StatelessWidget {
  final String? filePath;
  final VoidCallback onPick;

  const DocumentUploaderWidget({
    super.key,
    this.filePath,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final hasFile = filePath != null && filePath!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(LangKeys.documentAttachment),
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: onPick,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: hasFile ? AppColors.primary : AppColors.grey200,
                width: 1.2,
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  hasFile ? Icons.check_circle : Icons.upload_file_rounded,
                  size: 32.sp,
                  color: hasFile ? AppColors.success : AppColors.grey400,
                ),
                SizedBox(height: 8.h),
                Text(
                  hasFile ? filePath!.split('/').last : context.tr(LangKeys.documentAttachmentHint),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: hasFile ? AppColors.textPrimary : AppColors.textHint,
                    fontFamily: 'Cairo',
                  ),
                ),
                if (!hasFile) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'PDF, JPG, PNG up to 5MB',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.textHint,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
