import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/app_services/remote_services/service_locator.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../data/repos/register_repos_imple.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';
import '../widgets/register_button.dart';
import '../widgets/register_form.dart';
import '../widgets/register_header.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      RegisterCubit(getIt.get<RegisterRepoImpl>()),
      child: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {},
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.background,
          ),
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 8.h),
                    const RegisterHeader(),
                    SizedBox(height: 32.h),
                    const RegisterForm(),
                    SizedBox(height: 24.h),
                      RegisterButton(
                          formKey: _formKey
                      ),
                    SizedBox(height: 24.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          context.tr(LangKeys.alreadyHaveAccount),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                            fontFamily: 'Cairo',
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Text(
                            context.tr(LangKeys.signIn),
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
      ),
    );
  }
}
