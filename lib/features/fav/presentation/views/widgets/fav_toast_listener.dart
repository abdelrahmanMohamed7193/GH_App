import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../view_model/fav_cubit.dart';
import '../../view_model/fav_states.dart';

class FavToastListener extends StatelessWidget {
  final Widget child;

  const FavToastListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<FavCubit, FavState>(
      listenWhen: (prev, curr) =>
          curr is FavToggleSuccess || curr is FavToggleError,
      listener: (context, state) {
        final bool isError;
        final String message;

        if (state is FavToggleSuccess) {
          isError = false;
          message = state.isFavorite
              ? context.tr(LangKeys.favoriteAdded)
              : context.tr(LangKeys.favoriteRemoved);
        } else if (state is FavToggleError) {
          isError = true;
          message = context.tr(LangKeys.favoriteActionFailed);
        } else {
          return;
        }

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                message,
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
              backgroundColor: isError ? AppColors.error : AppColors.success,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
      },
      child: child,
    );
  }
}