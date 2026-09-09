import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:aqarat/features/profile/presentation/views/widgets/profile_view_body.dart'
    show ProfileViewBody;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ProfileCubit>()..getProfileData(),
      child: const Scaffold(body: SafeArea(child: ProfileViewBody())),
    );
  }
}
