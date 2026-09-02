import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/app_services/remote_services/service_locator.dart';
import '../../data/repos/forget_password_repo_impl.dart';
import '../view_model/forget_password_cubit.dart';
import '../widgets/forget_password_view_body.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordCubit(getIt.get<ForgetPasswordRepoImpl>()),
      child: const Scaffold(
        body: SafeArea(
          child: ForgetPasswordViewBody(),
        ),
      ),
    );
  }
}