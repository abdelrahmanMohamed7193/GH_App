import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_cubit.dart';
import 'package:aqarat/features/list_property/presentation/view_model/list_property_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListPropertyButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  const ListPropertyButton({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ListPropertyCubit, ListPropertyState>(
      listener: (context, state) {
        if (state is ListPropertySuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.tr(LangKeys.propertyRequestSuccess)),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.pop(context);
        } else if (state is ListPropertyErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.tr(state.errorMessage)),
              backgroundColor: AppColors.error,
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is ListPropertyLoadingState;
        return CustomButton(
          text: context.tr(LangKeys.listProperty),
          isLoading: isLoading,
          onPressed: isLoading
              ? null
              : () {
                  if (formKey.currentState!.validate()) {
                    context.read<ListPropertyCubit>().submitFromControllers();
                  }
                },
        );
      },
    );
  }
}
