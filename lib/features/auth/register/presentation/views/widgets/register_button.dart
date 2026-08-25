import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../core/router/app_routes.dart';
import '../../../../../../core/utils/toast.dart';
import '../../../../../../core/widgets/loading_widget.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';

class RegisterButton extends StatelessWidget {
  const RegisterButton({super.key, required this.formKey});
  final GlobalKey<FormState> formKey;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit , RegisterState>(
      listener: (context,state){
        if(state is RegisterSuccess){
          Toast.showSuccessToast(msg: state.registerModel.message.toString(),
              context: context);
          final email = context.read<RegisterCubit>().emailController.text;
          context.pushNamed(Routes.verifyEmail, arguments: email);
        }
        else if(state is RegisterError){
          Toast.showErrorToast(msg: state.message.toString(),
              context: context);
        }
      },
      builder: (context, state) {
        var registerCubit = context.read<RegisterCubit>();

        return    ConditionalBuilder(
          condition: state is ! RegisterLoading,
          fallback: (context)=>LoadingWidget(),
          builder: (context){
            return  CustomButton(
              text: "انشاء حساب",
              onPressed: (){
                if (formKey.currentState!.validate()) {
                    registerCubit.register(
                      name: registerCubit.nameController.text,
                      email: registerCubit.emailController.text,
                      password:  registerCubit.passwordController.text,


                    );

                }
              },
            );
          },
        );
      },
    );
  }
}
