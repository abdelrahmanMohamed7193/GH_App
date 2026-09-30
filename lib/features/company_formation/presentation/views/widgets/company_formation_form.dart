import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/validators.dart';
import 'package:aqarat/core/widgets/custom_text_field.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_cubit.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'hq_type_selector_widget.dart';

class CompanyFormationForm extends StatefulWidget {
  const CompanyFormationForm({super.key});

  @override
  State<CompanyFormationForm> createState() => _CompanyFormationFormState();
}

class _CompanyFormationFormState extends State<CompanyFormationForm> {
  late final CompanyFormationCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<CompanyFormationCubit>();
    _cubit.phoneController.addListener(_onPhoneChanged);
  }

  void _onPhoneChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _cubit.phoneController.removeListener(_onPhoneChanged);
    super.dispose();
  }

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
              validator: AppValidators.phone,
            ),
            if (AppValidators.detectPhoneCountry(
                  cubit.phoneController.text,
                )['isValid'] ==
                true) ...[
              SizedBox(height: 4.h),
              Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 14.sp,
                    color: AppColors.success,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    '${AppValidators.detectPhoneCountry(cubit.phoneController.text)['message']} (${AppValidators.detectPhoneCountry(cubit.phoneController.text)['country']}) ✓',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.success,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
            SizedBox(height: 16.h),
            CustomTextField(
              controller: cubit.companyTypeController,
              labelText: context.tr(LangKeys.companyType),
              hintText: 'e.g., LLC, Sole Proprietorship',
              prefixIcon: Icons.category_outlined,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return '${context.tr(LangKeys.companyType)} ${context.tr(LangKeys.nameRequired)}';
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
