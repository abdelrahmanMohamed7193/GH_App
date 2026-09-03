import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/app_services/remote_services/service_locator.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/router/app_routes.dart';
import '../../../../../../core/utils/toast.dart';
import '../../../data/repos/login_repos_imple.dart';
import '../../view_model/login_cubit.dart';
import '../../view_model/login_states.dart';
import '../widgets/login_button.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(getIt.get<LoginRepoImpl>()),
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Toast.showSuccessToast(
              msg: context.tr(LangKeys.loginSuccess),
              context: context,
            );
            context.pushNamedAndRemoveUntil(Routes.layout);
          } else if (state is LoginUnverifiedEmailState) {
            Toast.showErrorToast(msg: context.tr(state.message), context: context);
            context.pushNamed(
              Routes.verifyEmail,
              arguments: context.read<LoginCubit>().emailController.text.trim(),
            );
          } else if (state is LoginError) {
            Toast.showErrorToast(msg: context.tr(state.message), context: context);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 60.h),
                  const LoginHeader(),
                  SizedBox(height: 40.h),
                  const LoginForm(),
                  const LoginButton(),
                  SizedBox(height: 32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        context.tr(LangKeys.dontHaveAccount),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/register');
                        },
                        child: Text(
                          context.tr(LangKeys.registerNow),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
