import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../view_model/forget_password_cubit.dart';
import '../view_model/forget_password_states.dart';
import 'forget_password_header.dart';
import 'forget_password_form.dart';
import 'forget_password_success.dart';

class ForgetPasswordViewBody extends StatelessWidget {
  const ForgetPasswordViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
      builder: (context, state) {
        if (state is ForgetPasswordSuccessState) {
          return   ForgetPasswordSuccess();
        }

        return const SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),

              ForgetPasswordHeader(),

              SizedBox(height: 40),

              ForgetPasswordForm(),
            ],
          ),
        );
      },
    );
  }
}