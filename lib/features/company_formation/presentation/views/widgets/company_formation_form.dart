import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_cubit.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'document_uploader_widget.dart';
import 'hq_type_selector_widget.dart';

class CompanyFormationForm extends StatelessWidget {
  const CompanyFormationForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CompanyFormationCubit>();

    return BlocBuilder<CompanyFormationCubit, CompanyFormationStates>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              controller: cubit.fullNameController,
              labelText: context.tr(LangKeys.fullName),
              hintText: context.tr(LangKeys.fullNameHint),
              prefixIcon: Icons.person_outline,
              keyboardType: TextInputType.name,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.tr(LangKeys.nameRequired);
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              controller: cubit.phoneController,
              labelText: context.tr(LangKeys.phoneWhatsapp),
              hintText: context.tr(LangKeys.phoneHint),
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.tr(LangKeys.phoneRequired);
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            DropdownButtonFormField<String>(
              value: cubit.selectedCompanyType,
              decoration: InputDecoration(
                labelText: context.tr(LangKeys.companyType),
                labelStyle: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: AppColors.textHint,
                ),
                filled: true,
                fillColor: AppColors.grey50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.grey200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(color: AppColors.grey200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              ),
              hint: Text(
                context.tr(LangKeys.companyType),
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 14.sp,
                  color: AppColors.textHint,
                ),
              ),
              items: [
                DropdownMenuItem(
                  value: 'LLC',
                  child: Text(context.tr(LangKeys.companyTypeLLC)),
                ),
                DropdownMenuItem(
                  value: 'SoleProprietorship',
                  child: Text(context.tr(LangKeys.companyTypeSoleProprietorship)),
                ),
                DropdownMenuItem(
                  value: 'JointStock',
                  child: Text(context.tr(LangKeys.companyTypeJointStock)),
                ),
              ],
              onChanged: cubit.selectCompanyType,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.tr(LangKeys.companyType) + ' ${context.tr(LangKeys.nameRequired)}';
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              controller: cubit.companyNameController,
              labelText: context.tr(LangKeys.companyName),
              hintText: context.tr(LangKeys.companyName),
              prefixIcon: Icons.business_outlined,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return context.tr(LangKeys.nameRequired);
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            HqTypeSelectorWidget(
              selectedValue: cubit.selectedHqType,
              onChanged: cubit.selectHqType,
            ),
            SizedBox(height: 16.h),
            DocumentUploaderWidget(
              filePath: cubit.selectedDocumentPath,
              onPick: () async {
                try {
                  final picked = await ImagePicker().pickImage(
                    source: ImageSource.gallery,
                  );
                  if (picked != null) cubit.pickDocument(picked.path);
                } catch (_) {
                  // TODO: add file_picker for PDF support; gallery covers JPG/PNG for now.
                }
              },
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              controller: cubit.notesController,
              labelText: context.tr(LangKeys.additionalNotes),
              hintText: context.tr(LangKeys.additionalNotes),
              prefixIcon: Icons.note_alt_outlined,
              maxLines: 4,
              keyboardType: TextInputType.multiline,
            ),
          ],
        );
      },
    );
  }
}
