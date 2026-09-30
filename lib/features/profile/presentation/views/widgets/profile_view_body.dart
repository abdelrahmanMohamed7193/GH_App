import 'package:aqarat/core/app_services/local_services/cache_helper.dart';
import 'package:aqarat/core/app_services/local_services/cache_token.dart';
import 'package:aqarat/core/app_services/remote_services/service_locator.dart';
import 'package:aqarat/core/constants/app_colors.dart';
import 'package:aqarat/core/extensions/navigation_extension.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/core/widgets/custom_button.dart';
import 'package:aqarat/core/widgets/profile_avatar.dart';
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
        BlocProvider<MyBookingsCubit>.value(
          value: getIt<MyBookingsCubit>()..getMyBookings(),
        ),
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
                      name:
                          userModel?.fullName ?? context.tr(LangKeys.userName),
                      email: userModel?.email ?? 'user@example.com',
                    ),
                    SizedBox(height: 12.h),
                    _buildStats(context),
                    SizedBox(height: 12.h),
                    _buildMenu(context),
                    SizedBox(height: 12.h),
                    _buildContactUs(context),
                    SizedBox(height: 20.h),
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

  Widget _buildModernHeader(
    BuildContext context, {
    required String name,
    required String email,
  }) {
    final String? phone =
        (CacheHelper.getData(key: "userPhone") as String?) ??
        (CacheHelper.getData(key: "phone") as String?);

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
          const ProfileAvatar(size: 84),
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
                SizedBox(height: 6.h),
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
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.successSoft,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_rounded,
                            size: 13.sp,
                            color: AppColors.success,
                          ),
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
                    if (phone != null && phone.isNotEmpty) ...[
                      SizedBox(width: 8.w),
                      Flexible(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 12.sp,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: 4.w),
                              Flexible(
                                child: Text(
                                  phone,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: AppColors.primary,
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ] else ...[
                      SizedBox(width: 8.w),
                      // Flexible(
                      //   child: Container(
                      //     padding: EdgeInsets.symmetric(
                      //       horizontal: 8.w,
                      //       vertical: 4.h,
                      //     ),
                      //     decoration: BoxDecoration(
                      //       color: AppColors.primarySoft,
                      //       borderRadius: BorderRadius.circular(20.r),
                      //     ),
                      //     child: Row(
                      //       mainAxisSize: MainAxisSize.min,
                      //       children: [
                      //         Icon(
                      //           Icons.email_outlined,
                      //           size: 12.sp,
                      //           color: AppColors.primary,
                      //         ),
                      //         SizedBox(width: 4.w),
                      //         // Flexible(
                      //         //   child: Text(
                      //         //     email,
                      //         //     maxLines: 1,
                      //         //     overflow: TextOverflow.ellipsis,
                      //         //     style: TextStyle(
                      //         //       fontSize: 11.sp,
                      //         //       color: AppColors.primary,
                      //         //       fontFamily: 'Cairo',
                      //         //       fontWeight: FontWeight.bold,
                      //         //     ),
                      //         //   ),
                      //         // ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ],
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
    final bookingsCount = context
        .watch<MyBookingsCubit>()
        .bookings
        .length
        .toString();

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
            onTap: () => context.pushNamed(Routes.myBookings),
          ),
          _buildDivider(),
          _buildStatItem(
            context: context,
            value: favCount,
            label: context.tr(LangKeys.favorites),
            icon: Icons.favorite_rounded,
            onTap: () => context.pushNamed(Routes.favorites),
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
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: const BoxDecoration(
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
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1.w,
      height: 44.h,
      color: AppColors.grey200.withValues(alpha: 0.8),
    );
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
            icon: Icons.favorite_border,
            title: context.tr(LangKeys.favorites),
            onTap: () => context.pushNamed(Routes.favorites),
          ),
          _buildDividerHorizontal(),
          _buildMenuItem(
            context: context,
            icon: Icons.calendar_today_outlined,
            title: context.tr(LangKeys.myBookings),
            onTap: () => context.pushNamed(Routes.myBookings),
          ),
          _buildDividerHorizontal(),
          _buildCompanyMenuItem(
            context: context,
            title: context.tr(LangKeys.aboutUs),
            onTap: () => _showAboutCompanyDialog(context),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDividerHorizontal() {
    return Divider(
      height: 1.h,
      thickness: 0.6,
      color: AppColors.grey200.withValues(alpha: 0.8),
      indent: 16.w,
      endIndent: 16.w,
    );
  }

  Widget _buildCompanyMenuItem({
    required BuildContext context,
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
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  'assets/images/LogoGH.png',
                  width: 28.w,
                  height: 28.w,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.business_rounded,
                    size: 20.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'GH Real Estate',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.secondary,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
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

  void _showAboutCompanyDialog(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final String description = isArabic
        ? 'Global Holding — شريكك العقاري المتكامل في مصر والإمارات. مع خبرة +15 عاماً في السوق العقاري، نغطي التطوير العقاري، المبيعات الأولية وإعادة البيع، الاستثمار، الإيجار وإدارة الأملاك — كل ذلك وأكثر تحت سقف واحد موثوق.'
        : 'Global Holding — your all-in-one real estate partner in Egypt & the UAE. With +15 years of real estate market experience, we cover development, primary & resale, investment, rent and property management — all and more under one trusted roof.';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 36.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.grey300,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset(
                  'assets/images/LogoGH.png',
                  width: 72.w,
                  height: 72.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 14.h),
              Text(
                'Global Holding',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'GH Real Estate',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                  fontFamily: 'Cairo',
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                  fontFamily: 'Cairo',
                  height: 1.5,
                ),
              ),
              SizedBox(height: 20.h),

              // Contact Info Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBackground.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.grey200.withValues(alpha: 0.8),
                    width: 1.w,
                  ),
                ),
                child: Column(
                  children: [
                    // Location
                    // _buildContactInfoRow(
                    //   icon: Icons.location_on_outlined,
                    //   color: AppColors.primary,
                    //   text: isArabic
                    //       ? 'دبي، الإمارات العربية المتحدة'
                    //       : 'Dubai, United Arab Emirates',
                    //   onTap: null,
                    // ),
                    SizedBox(height: 10.h),
                    // Phone + WhatsApp Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildContactActionChip(
                            icon: Icons.phone_outlined,
                            label: isArabic ? 'اتصال' : 'Call',
                            color: AppColors.primary,
                            onTap: () => _launchUrl('tel:+201097639878'),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: _buildContactActionChip(
                            assetIconPath: 'assets/images/wtsLogo.png',
                            label: isArabic ? 'واتساب' : 'WhatsApp',
                            color: const Color(0xFF25D366),
                            onTap: () =>
                                _launchUrl('https://wa.me/201097639878'),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        // Expanded(
                        //   child: _buildContactActionChip(
                        //     icon: Icons.email_outlined,
                        //     label: isArabic ? 'بريد' : 'Email',
                        //     color: const Color(0xFFEA4335),
                        //     onTap: () =>
                        //         _launchUrl('mailto:info@globalholding.com'),
                        //   ),
                        // ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    isArabic ? 'حسناً' : 'OK',
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContactInfoRow({
    required IconData icon,
    required Color color,
    required String text,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Row(
        children: [
          Icon(icon, size: 18.sp, color: color),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactActionChip({
    IconData? icon,
    String? assetIconPath,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        splashColor: color.withValues(alpha: 0.15),
        child: Ink(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: color.withValues(alpha: 0.2), width: 1.w),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (assetIconPath != null)
                Image.asset(assetIconPath, width: 20.sp, height: 20.sp)
              else if (icon != null)
                Icon(icon, size: 20.sp, color: color),
              SizedBox(height: 4.h),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: color,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactUs(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppColors.softShadow,
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.06),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.support_agent_rounded,
                  size: 20.sp,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(LangKeys.contactUs),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    context.tr(LangKeys.followUs),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
            decoration: BoxDecoration(
              color: AppColors.scaffoldBackground.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.grey200.withValues(alpha: 0.8),
                width: 1.w,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSocialCard(
                  assetPath: 'assets/images/facebook.png',
                  label: 'Facebook',
                  color: const Color(0xFF1877F2),
                  onTap: () => _launchUrl(
                    'https://www.facebook.com/share/1BvfFCKcbw/?mibextid=wwXIfr',
                  ),
                ),
                _buildSocialCard(
                  assetPath: 'assets/images/instagram.jpg',
                  label: 'Instagram',
                  color: const Color(0xFFE1306C),
                  isJpg: true,
                  onTap: () => _launchUrl(
                    'https://www.instagram.com/global_holding_real_estate?igsh=MWNsMTk3N3hrYnM5cg==',
                  ),
                ),
                _buildSocialCard(
                  assetPath: 'assets/images/tikTok.png',
                  label: 'TikTok',
                  color: const Color(0xFF010101),
                  onTap: () => _launchUrl(
                    'https://www.tiktok.com/@globalholdingrealestate?_r=1&_t=ZS-990v23GTttR',
                  ),
                ),
                _buildSocialCard(
                  assetPath: 'assets/images/linkedIn.png',
                  label: 'LinkedIn',
                  color: const Color(0xFF0A66C2),
                  onTap: () => _launchUrl(
                    'https://www.linkedin.com/company/global-holding-ghpm/',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialCard({
    required String assetPath,
    required String label,
    required Color color,
    required VoidCallback onTap,
    bool isJpg = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14.r),
            splashColor: color.withValues(alpha: 0.15),
            highlightColor: color.withValues(alpha: 0.08),
            child: Ink(
              width: 52.w,
              height: 52.w,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color: color.withValues(alpha: 0.2),
                  width: 1.2.w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(10.w),
                  child: isJpg
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: Image.asset(
                            assetPath,
                            width: 28.w,
                            height: 28.w,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Image.asset(
                          assetPath,
                          width: 28.w,
                          height: 28.w,
                          fit: BoxFit.contain,
                        ),
                ),
              ),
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
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Future<void> _logout(BuildContext context) async {
    await CacheTokenManger.clearUserToken();
    await CacheHelper.clearAll();
    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        Routes.login,
        (route) => false,
      );
    }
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
          onPressed: () => _logout(context),
        ),
      ),
    );
  }
}
