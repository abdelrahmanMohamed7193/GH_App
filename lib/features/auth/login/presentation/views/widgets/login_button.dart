import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../view_model/login_cubit.dart';
import '../../view_model/login_states.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();
        // cubit. emailController.text = "mustafa.bahr12323@gmail.com";
        // cubit.  passwordController.text = "Mm@123456";
        return CustomButton(
          text: context.tr(LangKeys.login),
          isLoading: state is LoginLoading,
          onPressed: () => cubit.login(),
        );
      },
    );
  }
}
