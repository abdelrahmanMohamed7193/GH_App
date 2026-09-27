import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/features/company_formation/data/repos/company_formation_repo_impl.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_cubit.dart';
import 'package:aqarat/features/company_formation/presentation/view_model/company_formation_states.dart';
import 'package:aqarat/features/company_formation/presentation/views/widgets/company_formation_form.dart';
import 'package:aqarat/features/company_formation/presentation/views/widgets/company_formation_header_card.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompanyFormationView extends StatelessWidget {
  const CompanyFormationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CompanyFormationCubit(getIt.get<CompanyFormationRepoImpl>()),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18.sp,
              color: AppColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr(LangKeys.companyFormation),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              fontFamily: 'Cairo',
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: 12.w),
              child: Container(
                padding: EdgeInsets.all(8.w),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  size: 20.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        body: BlocConsumer<CompanyFormationCubit, CompanyFormationStates>(
          listener: (context, state) {
            if (state is CompanyFormationSuccessState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.success,
                ),
              );
              Navigator.pop(context);
            } else if (state is CompanyFormationFailureState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<CompanyFormationCubit>();
            return SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    const CompanyFormationHeaderCard(),
                    SizedBox(height: 24.h),
                    const CompanyFormationForm(),
                    SizedBox(height: 24.h),
                    CustomButton(
                      text: context.tr(LangKeys.submitCompanyRequest),
                      isLoading: state is CompanyFormationLoadingState,
                      onPressed: state is CompanyFormationLoadingState
                          ? null
                          : () {
                              if (!cubit.formKey.currentState!.validate()) {
                                return;
                              }
                              final selectionError =
                                  cubit.validateSelections();
                              if (selectionError != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      selectionError == 'companyTypeRequired'
                                          ? context.tr(LangKeys.companyType)
                                          : context.tr(LangKeys.hqStatus),
                                    ),
                                    backgroundColor: AppColors.error,
                                  ),
                                );
                                return;
                              }
                              cubit.submitCompanyFormationRequest();
                            },
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
