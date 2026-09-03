import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_router.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../core/utils/validators.dart';
import '../../../../../../../core/widgets/custom_text_field.dart';
import '../../../../../../core/router/app_routes.dart';
import '../../view_model/login_cubit.dart';
import '../../view_model/login_states.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();

        return Form(
          key: cubit.formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: cubit.emailController,
                hintText: 'example@email.com',
                labelText: context.tr(LangKeys.email),
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: AppValidators.email,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: cubit.passwordController,
                hintText: '••••••••',
                labelText: context.tr(LangKeys.password),
                prefixIcon: Icons.lock_outline,
                suffixIcon: cubit.obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: cubit.togglePasswordVisibility,
                obscureText: cubit.obscurePassword,
                textInputAction: TextInputAction.done,
                validator: AppValidators.loginPassword,
                onEditingComplete: () => cubit.login(),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {
                    context.pushNamed(Routes.forgetPassword);
                  },
                  child: Text(
                    context.tr(LangKeys.forgotPasswordQuestion),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.primary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
