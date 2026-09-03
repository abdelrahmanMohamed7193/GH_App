import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/constants/app_colors.dart';
import '../../../../../../../core/utils/validators.dart';
import '../../../../../../../core/widgets/custom_text_field.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  String _password = '';
  late final RegisterCubit _registerCubit;

  @override
  void initState() {
    super.initState();
    _registerCubit = context.read<RegisterCubit>();
    _registerCubit.passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    setState(() {
      _password = _registerCubit.passwordController.text;
    });
  }

  @override
  void dispose() {
    _registerCubit.passwordController.removeListener(_onPasswordChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final registerCubit = context.read<RegisterCubit>();
        return Form(
          key: registerCubit.formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: registerCubit.nameController,
                hintText: context.tr(LangKeys.fullNameHint),
                labelText: context.tr(LangKeys.name),
                prefixIcon: Icons.person_outline,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                validator: AppValidators.name,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: registerCubit.emailController,
                hintText: 'example@email.com',
                labelText: context.tr(LangKeys.email),
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: AppValidators.email,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: registerCubit.phoneController,
                hintText: context.tr(LangKeys.phoneHint),
                labelText: context.tr(LangKeys.phone),
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                validator: AppValidators.phone,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: registerCubit.passwordController,
                hintText: '••••••••',
                labelText: context.tr(LangKeys.password),
                prefixIcon: Icons.lock_outline,
                suffixIcon: registerCubit.obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: registerCubit.togglePasswordVisibility,
                obscureText: registerCubit.obscurePassword,
                textInputAction: TextInputAction.next,
                validator: AppValidators.password,
              ),
              SizedBox(height: 6.h),
              _buildPasswordHints(context, _password),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: registerCubit.confirmPasswordController,
                hintText: '••••••••',
                labelText: context.tr(LangKeys.confirmPassword),
                prefixIcon: Icons.lock_outline,
                suffixIcon: registerCubit.obscureConfirmPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: registerCubit.toggleConfirmPasswordVisibility,
                obscureText: registerCubit.obscureConfirmPassword,
                textInputAction: TextInputAction.done,
                validator: (value) => AppValidators.confirmPassword(
                  value,
                  registerCubit.passwordController.text,
                ),
                onEditingComplete: () => registerCubit.register(
                  name: registerCubit.nameController.text,
                  email: registerCubit.emailController.text,
                  password: registerCubit.passwordController.text,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPasswordHints(BuildContext context, String password) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHint(context, context.tr(LangKeys.hintEightChars), password.length >= 8),
        SizedBox(height: 2.h),
        _buildHint(context, context.tr(LangKeys.hintUpperCase), RegExp(r'[A-Z]').hasMatch(password)),
        SizedBox(height: 2.h),
        _buildHint(context, context.tr(LangKeys.hintLowerCase), RegExp(r'[a-z]').hasMatch(password)),
        SizedBox(height: 2.h),
        _buildHint(context, context.tr(LangKeys.hintNumber), RegExp(r'[0-9]').hasMatch(password)),
        SizedBox(height: 2.h),
        _buildHint(context, context.tr(LangKeys.hintSpecialChar), RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)),
      ],
    );
  }

  Widget _buildHint(BuildContext context, String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          size: 14.sp,
          color: isValid ? AppColors.success : AppColors.grey400,
        ),
        SizedBox(width: 6.w),
        Text(
          text,
          style: TextStyle(
            fontSize: 11.sp,
            color: isValid ? AppColors.success : AppColors.grey500,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}
