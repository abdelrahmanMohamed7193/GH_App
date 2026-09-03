import 'package:aqarat/lang/lang_keys.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../../core/widgets/loading_widget.dart';
import '../../view_model/verify_email_cubit.dart';
import '../../view_model/verify_email_states.dart';

class VerifyEmailButton extends StatelessWidget {
  const VerifyEmailButton({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyEmailCubit, VerifyEmailState>(
      builder: (context, state) {
        var cubit = context.read<VerifyEmailCubit>();
        return ConditionalBuilder(
          condition: state is! VerifyEmailLoading,
          fallback: (context) => const LoadingWidget(),
          builder: (context) {
            return CustomButton(
              text: context.tr(LangKeys.verify),
              onPressed: code.length < 6
                  ? null
                  : () {
                      cubit.verifyEmail(
                        email: cubit.emailController.text,
                        code: code,
                      );
                    },
            );
          },
        );
      },
    );
  }
}
