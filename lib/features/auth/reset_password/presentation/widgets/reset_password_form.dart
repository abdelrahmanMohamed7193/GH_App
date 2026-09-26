import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/utils/validators.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../view_model/reset_password_cubit.dart';

class ResetPasswordForm extends StatefulWidget {
  final String email;
  const ResetPasswordForm({super.key, required this.email});

  @override
  State<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<ResetPasswordForm> {
  bool _obscurePassword = true;
  String _password = '';
  late final ResetPasswordCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<ResetPasswordCubit>();
    _cubit.passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    setState(() {
      _password = _cubit.passwordController.text;
    });
  }

  @override
  void dispose() {
    _cubit.passwordController.removeListener(_onPasswordChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _cubit.formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _cubit.codeController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Verification Code',
              hintText: '123456',
              prefixIcon: const Icon(Icons.pin_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter verification code';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          TextFormField(
            controller: _cubit.passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: context.tr(LangKeys.newPassword),
              hintText: '********',
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            validator: AppValidators.password,
          ),
          SizedBox(height: 6.h),
          _buildPasswordHints(context, _password),
        ],
      ),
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
