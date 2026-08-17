import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/widgets/custom_button.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';

class RegisterButton extends StatelessWidget {
  const RegisterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();

        return CustomButton(
          text: 'إنشاء حساب',
          isLoading: state is RegisterLoading,
          onPressed: () => cubit.register(),
        );
      },
    );
  }
}
