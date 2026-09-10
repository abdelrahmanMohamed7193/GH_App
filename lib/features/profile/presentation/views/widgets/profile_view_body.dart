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
import 'package:url_launcher/url_launcher.dart';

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
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                state.error,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.error,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          );
        }

        final userModel = context.read<ProfileCubit>().profileModel;

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 16.h),
                    _buildModernHeader(
                      context,
                      name: userModel?.fullName ?? context.tr(LangKeys.userName),
                      email: userModel?.email ?? 'user@example.com',
                    ),
                    SizedBox(height: 20.h),
                    _buildStats(context),
                    SizedBox(height: 20.h),
                    _buildMenu(context),
                    SizedBox(height: 20.h),
                    _buildContactUs(context),
                    SizedBox(height: 24.h),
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

  Widget _buildModernHeader(BuildContext context, {required String name, required String email}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppColors.softShadow,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.06),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 84.w,
            height: 84.w,
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(color: AppColors.surface, width: 3.w),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppAssets.profile,
                width: 42.w,
                height: 42.w,
                colorFilter: const ColorFilter.mode(
                  AppColors.textWhite,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${context.tr(LangKeys.name)}: ',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Text(
                      '${context.tr(LangKeys.account)}: ',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textPrimary,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.successSoft,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified_rounded, size: 14.sp, color: AppColors.success),
                      SizedBox(width: 4.w),
                      Text(
                        context.tr(LangKeys.profile),
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.success,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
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
            icon: Icons.calendar_today_rounded,
          ),
          _buildDivider(),
          _buildStatItem(
            context: context,
            value: favCount,
            label: context.tr(LangKeys.favorites),
            icon: Icons.favorite_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required String value,
    required String label,
    required IconData icon,
  }) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20.sp, color: AppColors.primary),
          ),
          SizedBox(height: 8.h),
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
    return Container(width: 1.w, height: 48.h, color: AppColors.divider);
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
          _buildDividerHorizontal(),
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
            icon: Icons.info_outline,
            title: context.tr(LangKeys.aboutUs),
            onTap: () {},
          ),
          _buildMenuItem(
            context: context,
            icon: Icons.help_outline,
            title: context.tr(LangKeys.help),
            onTap: () {},
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDividerHorizontal() {
    return Divider(height: 1.h, thickness: 1, color: AppColors.divider, indent: 16.w, endIndent: 16.w);
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, size: 20.sp, color: AppColors.primary),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 14.sp,
              color: AppColors.textHint,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactUs(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.support_agent_rounded, size: 20.sp, color: AppColors.primary),
              SizedBox(width: 8.w),
              Text(
                context.tr(LangKeys.contactUs),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'Cairo',
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            'تابعنا على وسائل التواصل',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSocialButton(
                icon: Icons.camera_alt_rounded,
                label: 'Instagram',
                color: const Color(0xFFE1306C),
                onTap: () => _launchUrl('https://www.instagram.com/global_holding_real_estate?igsh=MWNsMTk3N3hrYnM5cg=='),
              ),
              _buildSocialButton(
                icon: Icons.facebook_rounded,
                label: 'Facebook',
                color: const Color(0xFF1877F2),
                onTap: () => _launchUrl('https://www.facebook.com/share/1BvfFCKcbw/?mibextid=wwXIfr'),
              ),
              _buildSocialButton(
                icon: Icons.music_note_rounded,
                label: 'TikTok',
                color: const Color(0xFF000000),
                onTap: () => _launchUrl('https://www.tiktok.com/@globalholdingrealestate?_r=1&_t=ZS-990v23GTttR'),
              ),
              _buildSocialButton(
                icon: Icons.business_center_rounded,
                label: 'LinkedIn',
                color: const Color(0xFF0A66C2),
                onTap: () => _launchUrl('https://www.linkedin.com/company/global-holding-ghpm/'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14.r),
            child: Ink(
              width: 52.w,
              height: 52.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(color: color.withValues(alpha: 0.15), width: 1.w),
              ),
              child: Icon(icon, size: 26.sp, color: color),
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            color: AppColors.textSecondary,
            fontFamily: 'Cairo',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildStickyLogout(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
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
