import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/app_services/local_services/cache_helper.dart';
import '../../../../../../core/app_services/remote_services/service_locator.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/extensions/navigation_extension.dart';
import '../../../../../../core/router/app_routes.dart';
import '../../../../../../core/utils/toast.dart';
import '../../../data/repos/verify_email_repos_imple.dart';
import '../../view_model/verify_email_cubit.dart';
import '../../view_model/verify_email_states.dart';
import '../widgets/verify_email_button.dart';
import '../widgets/verify_email_form.dart';
import '../widgets/verify_email_header.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  String code = '';

  @override
  Widget build(BuildContext context) {
    final email =
        (ModalRoute.of(context)?.settings.arguments as String?) ??
        (CacheHelper.getData(key: "userEmail") as String?) ??
        '';
    return BlocProvider(
      create: (context) =>
          VerifyEmailCubit(getIt.get<VerifyEmailRepoImpl>())
            ..emailController.text = email,
      child: BlocConsumer<VerifyEmailCubit, VerifyEmailState>(
        listener: (context, state) {
          if (state is VerifyEmailSuccess) {
            Toast.showSuccessToast(
              msg: context.tr(LangKeys.verifySuccess),
              context: context,
            );
            context.pushNamedAndRemoveUntil(Routes.layout);
          } else if (state is VerifyEmailError) {
            Toast.showErrorToast(msg: context.tr(state.message), context: context);
          } else if (state is ResendCodeSuccess) {
            Toast.showSuccessToast(msg: context.tr(state.message), context: context);
          } else if (state is ResendCodeError) {
            Toast.showErrorToast(msg: context.tr(state.message), context: context);
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(
                          Icons.arrow_back_ios_new,
                          color: AppColors.textPrimary,
                          size: 20.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    const VerifyEmailHeader(),
                    SizedBox(height: 16.h),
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
                    VerifyEmailForm(
                      onCompleted: (value) {
                        setState(() {
                          code = value;
                        });
                      },
                    ),
                    SizedBox(height: 24.h),
                    VerifyEmailButton(code: code),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.tr(LangKeys.didntReceiveCode),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.read<VerifyEmailCubit>().resendCode(
                              email: email,
                            );
                          },
                          child: Text(
                            context.tr(LangKeys.resendCode),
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
          );
        },
      ),
    );
  }
}
