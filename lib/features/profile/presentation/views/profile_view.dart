import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/features/profile/presentation/views/widgets/profile_view_body.dart'
    show ProfileViewBody;
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(child: ProfileViewBody()),
    );
  }
}
