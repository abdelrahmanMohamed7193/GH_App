import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/utils/validators.dart';
import '../../../../../../../core/widgets/custom_text_field.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();

        return Form(
          key: cubit.formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: cubit.nameController,
                hintText: 'الاسم الكامل',
                labelText: 'الاسم',
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: AppValidators.name,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: cubit.emailController,
                hintText: 'example@email.com',
                labelText: 'البريد الإلكتروني',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: AppValidators.email,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: cubit.phoneController,
                hintText: '01XXXXXXXXX',
                labelText: 'رقم الهاتف',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                validator: AppValidators.phone,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: cubit.passwordController,
                hintText: '••••••••',
                labelText: 'كلمة المرور',
                prefixIcon: Icons.lock_outline,
                suffixIcon: cubit.obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: cubit.togglePasswordVisibility,
                obscureText: cubit.obscurePassword,
                textInputAction: TextInputAction.next,
                validator: AppValidators.password,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: cubit.confirmPasswordController,
                hintText: '••••••••',
                labelText: 'تأكيد كلمة المرور',
                prefixIcon: Icons.lock_outline,
                suffixIcon: cubit.obscureConfirmPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: cubit.toggleConfirmPasswordVisibility,
                obscureText: cubit.obscureConfirmPassword,
                textInputAction: TextInputAction.done,
                validator: (value) => AppValidators.confirmPassword(
                  value,
                  cubit.passwordController.text,
                ),
                onEditingComplete: () => cubit.register(),
              ),
            ],
          ),
        );
      },
    );
  }
}
