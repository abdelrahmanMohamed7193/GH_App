import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../core/router/app_routes.dart';
import '../../../../../../core/utils/toast.dart';
import '../../../../../../core/widgets/loading_widget.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_states.dart';

class RegisterButton extends StatefulWidget {
  const RegisterButton({super.key, required this.formKey});
  final GlobalKey<FormState> formKey;

  @override
  State<RegisterButton> createState() => _RegisterButtonState();
}

class _RegisterButtonState extends State<RegisterButton> {
  String _savedEmail = '';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit , RegisterState>(
      listener: (context,state){
        if(state is RegisterSuccess){
          Toast.showSuccessToast(msg: context.tr(state.registerModel.message.toString()),
              context: context);
          context.pushNamed(Routes.verifyEmail, arguments: _savedEmail);
        }
        else if(state is RegisterError){
          Toast.showErrorToast(msg: context.tr(state.message.toString()),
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
              text: context.tr(LangKeys.createAccountButton),
              onPressed: (){
                if (widget.formKey.currentState!.validate()) {
                    _savedEmail = registerCubit.emailController.text;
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
