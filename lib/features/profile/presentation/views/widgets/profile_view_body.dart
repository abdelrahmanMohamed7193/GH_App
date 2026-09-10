import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/my_bookings/presentation/view_model/my_bookings_cubit.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_states.dart';
import 'package:aqarat/lang/lang_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileCubit>(
          create: (context) => getIt<ProfileCubit>()..getProfileData(),
        ),
        BlocProvider<FavCubit>.value(value: getIt<FavCubit>()),
        BlocProvider<MyBookingsCubit>.value(value: getIt<MyBookingsCubit>()),
      ],
      child: const FavoritesLoader(
        showToasts: false,
        child: _ProfileViewContent(),
      ),
    );
  }
}

class _ProfileViewContent extends StatelessWidget {
  const _ProfileViewContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is GetProfileDataLoadingState) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        } else if (state is GetProfileDataErrorState) {
          return Center(
            child: Text(
              state.error,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColors.error,
                fontFamily: 'Cairo',
              ),
            ),
          );
        }

        final userModel = context.read<ProfileCubit>().profileModel;

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildHeader(
                      context,
                      name: userModel?.fullName ?? context.tr(LangKeys.userName),
                      email: userModel?.email ?? 'user@example.com',
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        children: [
                          SizedBox(height: 24.h),
                          _buildStats(context),
                          SizedBox(height: 24.h),
                          _buildMenu(context),
                          SizedBox(height: 24.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _buildStickyLogout(context),
          ],
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, {required String name, required String email}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28.r),
          bottomRight: Radius.circular(28.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 96.w,
            height: 96.w,
            decoration: BoxDecoration(
              color: AppColors.textWhite,
              shape: BoxShape.circle,
              boxShadow: AppColors.softShadow,
            ),
            child: Center(
              child: SvgPicture.asset(
                AppAssets.profile,
                width: 54.w,
                height: 54.w,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Text(
            name,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            email,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.onPrimary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats(BuildContext context) {
    final favCount = context.watch<FavCubit>().favorites.length.toString();
    final bookingsCount = context.watch<MyBookingsCubit>().bookings.length.toString();

    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem(
            context: context,
            value: bookingsCount,
            label: context.tr(LangKeys.bookings),
          ),
          _buildDivider(),
          _buildStatItem(
            context: context,
            value: favCount,
            label: context.tr(LangKeys.favorites),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              fontFamily: 'Cairo',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1.w, height: 32.h, color: AppColors.divider);
  }

  Widget _buildMenu(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        children: [
          _buildMenuItem(
            context: context,
            icon: Icons.person_outline,
            title: context.tr(LangKeys.editProfile),
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            icon: Icons.favorite_border,
            title: context.tr(LangKeys.favorites),
            onTap: () => context.pushNamed(Routes.favorites),
          ),
          _buildMenuItem(
            context: context,
            icon: Icons.calendar_today_outlined,
            title: context.tr(LangKeys.myBookings),
            onTap: () => context.pushNamed(Routes.myBookings),
          ),
          _buildMenuItem(
            context: context,
            icon: Icons.help_outline,
            title: context.tr(LangKeys.help),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Icon(icon, size: 22.sp, color: AppColors.primary),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
              color: AppColors.textHint,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStickyLogout(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: CustomButton(
          text: context.tr(LangKeys.logout),
          onPressed: () {},
        ),
      ),
    );
  }
}
