import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_assets.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_cubit.dart';
import 'package:aqarat/features/fav/presentation/view_model/fav_states.dart';
import 'package:aqarat/features/fav/presentation/views/widgets/favorites_loader.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_cubit.dart';
import 'package:aqarat/features/profile/presentation/view_model/profile_states.dart';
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

        return SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(
                name: userModel?.fullName ?? 'اسم المستخدم',
                email: userModel?.email ?? 'user@example.com',
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    SizedBox(height: 24.h),
                    _buildStats(),
                    SizedBox(height: 24.h),
                    _buildMenu(context),
                    SizedBox(height: 24.h),
                    CustomButton(text: 'تسجيل الخروج', onPressed: () {}),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader({required String name, required String email}) {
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
            decoration: const BoxDecoration(
              color: AppColors.textWhite,
              shape: BoxShape.circle,
              // boxShadow: AppColors.softShadow,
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

  Widget _buildStats() {
    return BlocBuilder<FavCubit, FavState>(
      builder: (context, _) {
        final favCount = context.read<FavCubit>().favorites.length.toString();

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
              _buildStatItem('12', 'العقارات'),
              _buildDivider(),
              _buildStatItem('8', 'الحجوزات'),
              _buildDivider(),
              _buildStatItem(favCount, 'المفضلة'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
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
          _buildMenuItem(Icons.person_outline, 'تعديل الملف الشخصي', () {}),
          _buildMenuItem(Icons.bookmark_border, 'عقاراتي', () {}),
          _buildMenuItem(Icons.favorite_border, 'المفضلة', () {
            context.pushNamed(Routes.favorites);
          }),
          _buildMenuItem(Icons.calendar_today_outlined, 'حجوزاتي', () {
            context.pushNamed(Routes.myBookings);
          }),
          _buildMenuItem(Icons.settings_outlined, 'الإعدادات', () {}),
          _buildMenuItem(Icons.help_outline, 'المساعدة', () {}),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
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
}
