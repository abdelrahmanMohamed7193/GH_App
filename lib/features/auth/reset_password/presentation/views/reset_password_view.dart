import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/utils/toast.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/repos/reset_password_repo_impl.dart';
import '../view_model/reset_password_cubit.dart';
import '../view_model/reset_password_states.dart';
import '../widgets/reset_password_button.dart';
import '../widgets/reset_password_form.dart';
import '../widgets/reset_password_header.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final email = (ModalRoute.of(context)?.settings.arguments as String?) ?? '';

    return BlocProvider(
      create: (context) =>
          ResetPasswordCubit(getIt.get<ResetPasswordRepoImpl>()),
      child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
        listener: (context, state) {
          if (state is ResetPasswordSuccess) {
            Toast.showSuccessToast(
              msg: context.tr(LangKeys.resetPasswordSuccess),
              context: context,
            );
            context.pushNamedAndRemoveUntil(Routes.login);
          } else if (state is ResetPasswordError) {
            Toast.showErrorToast(
              msg: context.tr(state.message),
              context: context,
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.textPrimary,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    const ResetPasswordHeader(),
                    SizedBox(height: 8.h),
                    Text(
                      email,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(height: 32.h),
                    ResetPasswordForm(email: email),
                    SizedBox(height: 32.h),
                    ResetPasswordButton(email: email),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
